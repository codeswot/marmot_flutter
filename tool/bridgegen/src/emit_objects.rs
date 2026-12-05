use crate::classify::{upstream_path, walk, TypeRule};
use crate::emit_types::{
    adapter, conv_or, dart_name, docs, header, name_attr, rust_ty, DartName, Dir, Emitted, Rules,
};
use crate::load::Surface;
use anyhow::{bail, Context, Result};
use std::collections::BTreeSet;
use std::fmt::Write;
use uniffi_meta::{FnParamMetadata, MethodMetadata, ObjectImpl, Type};

/// Subscription receive methods: they also end when the handle's `cancel()` is called.
/// Upstream's pure free functions and no-arg handle constructors, run on the calling thread. The
/// generator can't see "touches storage", so each name here was checked against upstream's source.
const SYNC_FUNCTIONS: [&str; 5] = [
    "marmot_deployment_neutral",
    "marmot_deployment_white_noise",
    "max_file_media_ciphertext_bytes",
    "parse_media_imeta_tag",
    "verify_public_nostr_event_json",
];
const SYNC_CONSTRUCTORS: [&str; 2] = [
    "EmojiSetInstallControlFfi.new",
    "MediaFileTransferControlFfi.new",
];

const RECEIVE: [&str; 2] = ["next", "next_update"];

/// `Marmot.open(...)`, the entry point: a real static on the generated Dart class (an extension's
/// static is only reachable as `MarmotOpen.open`). The import comes from `dart_preamble` in
/// flutter_rust_bridge.yaml; the work is in lib/src/open.dart.
const MARMOT_OPEN: &str = "/// Opens (or, after a hot restart, replaces) the Marmot app at `rootPath`.\\n  /// `await RustLib.init()` must have run first. Same as `newWithConfiguration`,\\n  /// plus hot-restart safety and the Android context check.\\n  static Future<Marmot> open({required String rootPath, required List<String> relayUrls, required MarmotOptions options}) =>\\n      openMarmotRuntime(rootPath: rootPath, relayUrls: relayUrls, options: options);";

/// Last doc line of every `Marmot` constructor; frb copies it to the Dart constructor.
const MARMOT_CTOR_NOTE: &str =
    "    /// Prefer [Marmot.open]: it adds hot-restart safety and the Android context check.\n";

fn is_subscription(name: &str) -> bool {
    name.ends_with("Subscription")
}

/// `(declaration, argument)` for one parameter. Opaque handles are borrowed (`&X`), so the
/// Dart object stays usable after the call. frb 2.12 decodes `Option<&X>` as an owned `X`, so an
/// optional handle is an explicit `RustAutoOpaque<X>` (frb clones its Arc instead of moving it).
fn param(p: &FnParamMetadata, rules: &Rules, is_async: bool) -> Result<(String, String)> {
    let n = &p.name;
    if !matches!(dart_name(n), DartName::Plain) {
        bail!(
            "parameter `{n}` is a Dart keyword: frb renames it and has no attribute for parameters"
        );
    }
    let (decl, arg) = match &p.ty {
        Type::Object {
            name,
            imp: ObjectImpl::Struct,
            ..
        } => (format!("&{name}"), format!("{n}.inner.clone()")),
        Type::Optional { inner_type }
            if matches!(
                **inner_type,
                Type::Object {
                    imp: ObjectImpl::Struct,
                    ..
                }
            ) =>
        {
            let Type::Object { name, .. } = &**inner_type else {
                unreachable!()
            };
            let arg = if is_async {
                format!(
                    "match {n} {{ Some(v) => Some(v.read().await.inner.clone()), None => None }}"
                )
            } else {
                format!("{n}.map(|v| v.blocking_read().inner.clone())")
            };
            (format!("Option<RustAutoOpaque<{name}>>"), arg)
        }
        t => {
            let mut nested = None;
            walk(t, &mut |t| {
                if let Type::Object {
                    name,
                    imp: ObjectImpl::Struct,
                    ..
                } = t
                {
                    nested = Some(name.clone());
                }
            });
            if let Some(o) = nested {
                bail!("unsupported parameter `{n}`: opaque `{o}` nested other than in Option has no borrow rule");
            }
            (rust_ty(t)?, conv_or(n, t, rules, Dir::Down)?)
        }
    };
    Ok((format!("{n}: {decl}"), arg))
}

/// A signature's parameters: declarations, call arguments (comma-joined) and, for async calls,
/// the `let` lines that convert each argument before the call moves to the executor (an `&X`
/// cannot cross into its `async move`). frb has no argument defaults, so a uniffi default leaves
/// the parameter required and is listed in `not_carried` (api/surface.txt).
struct Params {
    decls: Vec<String>,
    args: String,
    lets: String,
}

fn params(
    at: &str,
    ps: &[FnParamMetadata],
    rules: &Rules,
    is_async: bool,
    not_carried: &mut Vec<String>,
) -> Result<Params> {
    let mut out = Params {
        decls: Vec::new(),
        args: String::new(),
        lets: String::new(),
    };
    let mut args = Vec::new();
    for p in ps {
        if let Some(lit) = &p.default {
            not_carried.push(format!("{at}({}) = {lit:?}", p.name));
        }
        let (d, mut a) = param(p, rules, is_async)?;
        if is_async && a != p.name {
            writeln!(out.lets, "        let {} = {a};", p.name).unwrap();
            a = p.name.clone();
        }
        out.decls.push(d);
        args.push(if p.by_ref { format!("&{a}") } else { a });
    }
    out.args = args.join(", ");
    Ok(out)
}

fn ret_ty(ret: &Option<Type>, throws: &Option<Type>) -> Result<String> {
    let t = match ret {
        Some(t) => rust_ty(t)?,
        None => "()".into(),
    };
    Ok(match throws {
        Some(e) => format!(" -> Result<{t}, {}>", rust_ty(e)?),
        None if ret.is_some() => format!(" -> {t}"),
        None => String::new(),
    })
}

/// Body converting the upstream `call`'s result to ours.
fn body(call: &str, ret: &Option<Type>, throws: &Option<Type>, rules: &Rules) -> Result<String> {
    let v = if throws.is_some() {
        format!("{call}?")
    } else {
        call.to_string()
    };
    let v = match ret {
        Some(t) => conv_or(&v, t, rules, Dir::Up)?,
        None => v,
    };
    Ok(if throws.is_some() {
        format!("Ok({v})")
    } else {
        v
    })
}

fn method(
    o: &mut String,
    m: &MethodMetadata,
    rules: &Rules,
    not_carried: &mut Vec<String>,
    renamed: &mut Vec<String>,
) -> Result<()> {
    let Params { decls, args, lets } = params(
        &format!("{}.{}", m.self_name, m.name),
        &m.inputs,
        rules,
        m.is_async,
        not_carried,
    )?;
    let sig_params = std::iter::once("&self".to_string())
        .chain(decls)
        .collect::<Vec<_>>()
        .join(", ");
    let ret = ret_ty(&m.return_type, &m.throws)?;
    // Polled outside any Tokio runtime (api/executor.rs), so upstream uses its own runtime.
    let ffi = format!(
        "crate::api::executor::run(async move {{ inner.__ffi_{}({args}).await }})",
        m.name
    );
    let call = match (m.is_async, m.takes_self_by_arc) {
        (true, false) => format!("{ffi}.await"),
        (true, true) => {
            bail!("unsupported async method taking `self: Arc<Self>`: no `__ffi_` wrapper")
        }
        (false, false) => format!("self.inner.{}({args})", m.name),
        (false, true) => format!("self.inner.clone().{}({args})", m.name),
    };
    let asy = if m.is_async { "async " } else { "" };
    docs(o, "    ", &m.docstring);
    name_attr(
        o,
        "    ",
        &format!("{}.{}", m.self_name, m.name),
        &m.name,
        renamed,
    );
    writeln!(o, "    pub {asy}fn {}({sig_params}){ret} {{", m.name).unwrap();
    if m.is_async {
        write!(o, "        let inner = self.inner.clone();\n{lets}").unwrap();
    }
    if m.is_async && is_subscription(&m.self_name) && RECEIVE.contains(&m.name.as_str()) {
        if !matches!(m.return_type, Some(Type::Optional { .. })) {
            bail!("receive method does not return Option: no value to end it with on cancel");
        }
        let none = if m.throws.is_some() {
            "Ok(None)"
        } else {
            "None"
        };
        let got = body("v", &m.return_type, &m.throws, rules)?;
        writeln!(o, "        let mut cancelled = self.cancel.subscribe();").unwrap();
        writeln!(o, "        tokio::select! {{\n            biased;\n            _ = cancelled.wait_for(|c| *c) => {none},").unwrap();
        writeln!(o, "            v = {ffi} => {got},\n        }}").unwrap();
    } else {
        writeln!(
            o,
            "        {}",
            body(&call, &m.return_type, &m.throws, rules)?
        )
        .unwrap();
    }
    writeln!(o, "    }}").unwrap();
    Ok(())
}

/// The sync `cancel()` every subscription handle gets: wakes pending receives and makes later
/// ones return at once, then runs upstream's own `cancel` when it has one.
fn cancel(o: &mut String, upstream_cancel: Option<&MethodMetadata>) -> Result<()> {
    o.push_str(
        "    /// Ends pending and later `next`/`next_update` calls with `null`. Idempotent.\n",
    );
    if let Some(m) = upstream_cancel {
        if !m.inputs.is_empty() || m.return_type.is_some() || m.throws.is_some() {
            bail!("upstream `cancel` takes arguments or returns a value: no rule to merge it into the sync cancel");
        }
        if m.docstring.is_some() {
            o.push_str("    ///\n");
            docs(o, "    ", &m.docstring);
        }
    }
    o.push_str(
        "    #[frb(sync)]\n    pub fn cancel(&self) {\n        self.cancel.send_replace(true);\n",
    );
    match upstream_cancel {
        None => {}
        Some(m) if !m.is_async => o.push_str("        self.inner.cancel();\n"),
        // Polled to completion outside any Tokio runtime (api/executor.rs); cancel() returns at once.
        Some(_) => o.push_str(
            "        let inner = self.inner.clone();\n        crate::api::executor::run(async move { inner.__ffi_cancel().await }).forget();\n",
        ),
    }
    o.push_str("    }\n");
    Ok(())
}

/// Whether any parameter type mentions a callback trait.
fn has_callback(ps: &[FnParamMetadata]) -> bool {
    let mut found = false;
    for p in ps {
        walk(&p.ty, &mut |t| {
            found |= matches!(
                t,
                Type::Object {
                    imp: ObjectImpl::CallbackTrait,
                    ..
                }
            )
        });
    }
    found
}

/// Callback adapters named anywhere in the given parameter lists.
fn adapters<'a>(ps: impl Iterator<Item = &'a FnParamMetadata>) -> Result<BTreeSet<&'static str>> {
    let mut names = BTreeSet::new();
    for p in ps {
        let mut found = Vec::new();
        walk(&p.ty, &mut |t| {
            if let Type::Object {
                name,
                imp: ObjectImpl::CallbackTrait,
                ..
            } = t
            {
                found.push(name.clone());
            }
        });
        for n in found {
            names.insert(adapter(&n)?);
        }
    }
    Ok(names)
}

fn uses(o: &mut String, adapters: BTreeSet<&str>) {
    o.push_str("#![allow(unused_imports)]\nuse super::types::*;\nuse super::upstream;\nuse flutter_rust_bridge::frb;\nuse std::sync::Arc;\nuse crate::frb_generated::RustAutoOpaque;\n");
    if !adapters.is_empty() {
        writeln!(
            o,
            "use crate::api::callbacks::{{{}}};",
            adapters.into_iter().collect::<Vec<_>>().join(", ")
        )
        .unwrap();
    }
}

/// `objects.rs` (every upstream object with its constructors and methods) and `functions.rs`.
pub fn emit(s: &Surface, rules: &Rules, tag: &str) -> Result<Emitted> {
    let mut not_carried = Vec::new();
    let mut renamed = Vec::new();
    for o in &s.objects {
        if rules.get(&o.name) != Some(&TypeRule::Opaque) {
            bail!("object `{}` is not classified Opaque", o.name);
        }
    }
    let mut o = header(tag);
    uses(
        &mut o,
        adapters(
            s.methods
                .iter()
                .flat_map(|m| &m.inputs)
                .chain(s.constructors.iter().flat_map(|c| &c.inputs)),
        )?,
    );
    for x in &s.objects {
        let up = upstream_path(&x.module_path, &x.name);
        let sub = is_subscription(&x.name);
        writeln!(o).unwrap();
        docs(&mut o, "", &x.docstring);
        let attr = if x.name == "Marmot" {
            format!("opaque, dart_code = \"{MARMOT_OPEN}\"")
        } else {
            "opaque".into()
        };
        writeln!(
            o,
            "#[frb({attr})]\npub struct {} {{\n    pub(crate) inner: Arc<{up}>,",
            x.name
        )
        .unwrap();
        if sub {
            o.push_str("    pub(crate) cancel: tokio::sync::watch::Sender<bool>,\n");
        }
        let init = if sub {
            ", cancel: tokio::sync::watch::Sender::new(false)"
        } else {
            ""
        };
        writeln!(o, "}}\n\nimpl From<Arc<{up}>> for {} {{\n    fn from(inner: Arc<{up}>) -> Self {{\n        Self {{ inner{init} }}\n    }}\n}}", x.name).unwrap();

        let ctors: Vec<_> = s
            .constructors
            .iter()
            .filter(|c| c.self_name == x.name)
            .collect();
        let methods: Vec<_> = s.methods.iter().filter(|m| m.self_name == x.name).collect();
        writeln!(o, "\nimpl {} {{", x.name).unwrap();
        for c in ctors {
            let at = format!("{}.{}", x.name, c.name);
            if c.is_async {
                bail!("unsupported async constructor `{at}`: no `__ffi_` wrapper for constructors");
            }
            let Params { decls, args, .. } = params(&at, &c.inputs, rules, false, &mut not_carried)
                .with_context(|| format!("in `{at}`"))?;
            let ret = ret_ty(
                &Some(Type::Object {
                    module_path: x.module_path.clone(),
                    name: x.name.clone(),
                    imp: ObjectImpl::Struct,
                }),
                &c.throws,
            )
            .with_context(|| format!("in `{at}`"))?;
            // Upstream constructors return `Self` or `Arc<Self>`; `Arc::from` takes either.
            let call = format!(
                "Arc::<{up}>::from({up}::{}({args}){})",
                c.name,
                if c.throws.is_some() { "?" } else { "" }
            );
            docs(&mut o, "    ", &c.docstring);
            // Marmot's constructors open storage, so they stay async; a no-arg `new` on any other
            // handle must be on the list.
            if x.name != "Marmot" && c.name == "new" && c.inputs.is_empty() {
                if !SYNC_CONSTRUCTORS.contains(&at.as_str()) {
                    bail!("no-arg constructor `{at}` would become sync: check upstream that it touches no runtime, storage or callback, then add it to SYNC_CONSTRUCTORS, or make it async by hand");
                }
                o.push_str("    #[frb(sync)]\n");
            }
            if x.name == "Marmot" {
                if c.docstring.is_some() {
                    o.push_str("    ///\n");
                }
                o.push_str(MARMOT_CTOR_NOTE);
            }
            writeln!(o, "    pub fn {}({}){ret} {{", c.name, decls.join(", ")).unwrap();
            let v = format!("{}::from({call})", x.name);
            writeln!(
                o,
                "        {}\n    }}",
                if c.throws.is_some() {
                    format!("Ok({v})")
                } else {
                    v
                }
            )
            .unwrap();
        }
        let mut upstream_cancel = None;
        for m in methods {
            if sub && m.name == "cancel" {
                upstream_cancel = Some(m);
                continue;
            }
            method(&mut o, m, rules, &mut not_carried, &mut renamed)
                .with_context(|| format!("in `{}.{}`", m.self_name, m.name))?;
        }
        if sub {
            cancel(&mut o, upstream_cancel).with_context(|| format!("in `{}.cancel`", x.name))?;
        }
        writeln!(o, "}}").unwrap();
    }

    let mut f = header(tag);
    uses(
        &mut f,
        adapters(s.functions.iter().flat_map(|x| &x.inputs))?,
    );
    for x in &s.functions {
        let at = &x.name;
        if x.is_async {
            bail!("unsupported async function `{at}`: no `__ffi_` wrapper for free functions");
        }
        let Params { decls, args, .. } = params(at, &x.inputs, rules, false, &mut not_carried)
            .with_context(|| format!("in `{at}`"))?;
        let ret = ret_ty(&x.return_type, &x.throws).with_context(|| format!("in `{at}`"))?;
        writeln!(f).unwrap();
        docs(&mut f, "", &x.docstring);
        name_attr(&mut f, "", at, at, &mut renamed);
        // Async free functions bailed above; one without a callback can still block, so it must be
        // on the list.
        if !has_callback(&x.inputs) {
            if !SYNC_FUNCTIONS.contains(&at.as_str()) {
                bail!("free function `{at}` would become sync: check upstream that it touches no runtime, storage or callback, then add it to SYNC_FUNCTIONS, or leave it async");
            }
            f.push_str("#[frb(sync)]\n");
        }
        writeln!(f, "pub fn {at}({}){ret} {{", decls.join(", ")).unwrap();
        writeln!(
            f,
            "    {}\n}}",
            body(
                &format!("{}({args})", upstream_path(&x.module_path, at)),
                &x.return_type,
                &x.throws,
                rules
            )?
        )
        .unwrap();
    }
    Ok(Emitted {
        files: vec![("objects.rs", o), ("functions.rs", f)],
        defaults_not_carried: not_carried,
        dart_renamed: renamed,
    })
}
