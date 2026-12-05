use crate::classify::{named, upstream_path, walk, TypeRule};
use crate::emit_dart::{camel, dart_ty};
use crate::emit_types::{
    adapter, conv_or, dart_name, docs, header, input_only, name_attr, rust_ty, DartName, Dir,
    Emitted, Rules,
};
use crate::load::Surface;
use anyhow::{bail, Context, Result};
use std::collections::BTreeSet;
use std::fmt::Write;
use uniffi_meta::{ConstructorMetadata, FnParamMetadata, MethodMetadata, ObjectImpl, Type};

/// Sync candidates are free functions with no callback (as a parameter or inside a record) and
/// no-arg handle constructors. The generator can't see "touches storage", so each one is checked
/// against upstream's source and listed: SYNC_* when pure (runs on the calling thread), ASYNC_*
/// when it touches storage or the runtime (runs on frb's worker pool).
const SYNC_FUNCTIONS: [&str; 5] = [
    "marmot_deployment_neutral",
    "marmot_deployment_white_noise",
    "max_file_media_ciphertext_bytes",
    "parse_media_imeta_tag",
    "verify_public_nostr_event_json",
];
const ASYNC_FUNCTIONS: [&str; 0] = [];
const SYNC_CONSTRUCTORS: [&str; 2] = [
    "EmojiSetInstallControlFfi.new",
    "MediaFileTransferControlFfi.new",
];
const ASYNC_CONSTRUCTORS: [&str; 0] = [];
const LISTS_AT: &str = "tool/bridgegen/src/emit_objects.rs";

/// The lists `emit` sorts sync candidates by. Every candidate must be in exactly one list, and
/// every entry must still be a candidate upstream.
#[derive(Clone, Copy, Default)]
pub struct Lists {
    pub sync_functions: &'static [&'static str],
    pub async_functions: &'static [&'static str],
    pub sync_constructors: &'static [&'static str],
    pub async_constructors: &'static [&'static str],
}

pub const LISTS: Lists = Lists {
    sync_functions: &SYNC_FUNCTIONS,
    async_functions: &ASYNC_FUNCTIONS,
    sync_constructors: &SYNC_CONSTRUCTORS,
    async_constructors: &ASYNC_CONSTRUCTORS,
};

type List = (&'static str, &'static [&'static str]);

/// Whether the sync candidate `at` runs sync, from the (SYNC_*, ASYNC_*) pair it belongs to.
fn is_sync(what: &str, at: &str, [(sn, sync), (an, asyn)]: [List; 2]) -> Result<bool> {
    match (sync.contains(&at), asyn.contains(&at)) {
        (true, false) => Ok(true),
        (false, true) => Ok(false),
        (true, true) => bail!("{what} `{at}` is in both {sn} and {an} in {LISTS_AT}: keep one"),
        (false, false) => bail!("{what} `{at}` is not listed: check upstream's source, then add it to {sn} (pure) or {an} (touches storage or the runtime) in {LISTS_AT}"),
    }
}

/// Fails on an entry of `list` that is no longer a sync candidate upstream.
fn stale(what: &str, (name, list): List, met: &BTreeSet<String>) -> Result<()> {
    match list.iter().find(|e| !met.contains(**e)) {
        Some(e) => bail!("`{e}` in {name} is no {what} upstream (gone, renamed or reshaped): remove it from {LISTS_AT}"),
        None => Ok(()),
    }
}

/// Subscription receive methods: they also end when the handle's `cancel()` is called.
const RECEIVE: [&str; 2] = ["next", "next_update"];

fn is_subscription(name: &str) -> bool {
    name.ends_with("Subscription")
}

/// A handle parameter type: an upstream object (`inner` holds its `Arc`) or a callback adapter
/// (rust/src/api/callbacks.rs; `Clone` shares its Dart callbacks). Returns the Rust type and the
/// upstream value read from `v` (an `&X`, or a lock guard on one).
fn handle(t: &Type, v: &str) -> Result<Option<(String, String)>> {
    Ok(match t {
        Type::Object {
            name,
            imp: ObjectImpl::Struct,
            ..
        } => Some((name.clone(), format!("{v}.inner.clone()"))),
        Type::Object {
            name,
            imp: ObjectImpl::CallbackTrait,
            module_path,
        } => Some((
            adapter(name)?.to_string(),
            format!(
                "Arc::new({v}.clone()) as Arc<dyn {}>",
                upstream_path(module_path, name)
            ),
        )),
        _ => None,
    })
}

/// `(declaration, argument)` for one parameter. Handles are borrowed (`&X`), so the Dart object
/// stays usable after the call. frb 2.12 decodes `Option<&X>` as an owned `X`, so an optional
/// handle is an explicit `RustAutoOpaque<X>` (frb clones its Arc instead of moving it).
fn param(p: &FnParamMetadata, rules: &Rules, is_async: bool) -> Result<(String, String)> {
    let n = &p.name;
    if !matches!(dart_name(n), DartName::Plain) {
        bail!(
            "parameter `{n}` is a Dart keyword: frb renames it and has no attribute for parameters"
        );
    }
    if let Some((name, arg)) = handle(&p.ty, n)? {
        return Ok((format!("{n}: &{name}"), arg));
    }
    if let Type::Optional { inner_type } = &p.ty {
        let guard = if is_async {
            "v.read().await"
        } else {
            "v.blocking_read()"
        };
        if let Some((name, up)) = handle(inner_type, guard)? {
            let arg = if is_async {
                format!("match {n} {{ Some(v) => Some({up}), None => None }}")
            } else {
                format!("{n}.map(|v| {up})")
            };
            return Ok((format!("{n}: Option<RustAutoOpaque<{name}>>"), arg));
        }
    }
    let mut nested = None;
    walk(&p.ty, &mut |t| {
        if let Type::Object { name, .. } = t {
            nested = Some(name.clone());
        }
    });
    if let Some(o) = nested {
        bail!("unsupported parameter `{n}`: handle `{o}` nested other than in Option has no borrow rule");
    }
    Ok((
        format!("{n}: {}", rust_ty(&p.ty)?),
        conv_or(n, &p.ty, rules, Dir::Down)?,
    ))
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

/// Whether any parameter holds a callback, directly or inside a record or enum in `holders`
/// (emit_types::input_only).
fn has_callback(ps: &[FnParamMetadata], holders: &BTreeSet<String>) -> bool {
    let mut found = false;
    for p in ps {
        walk(&p.ty, &mut |t| {
            found |= matches!(
                t,
                Type::Object {
                    imp: ObjectImpl::CallbackTrait,
                    ..
                }
            ) || named(t).is_some_and(|n| holders.contains(n))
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

/// One `Marmot` constructor: a `constructors.rs` function that goes through the hot-restart
/// registry (api/runtime.rs) with a trailing `owner_port`, and a Dart static under upstream's name
/// that passes this isolate's owner port (lib/src/open.dart). `newInstance` is frb's spelling of
/// `new`: Dart has no async unnamed constructor.
fn marmot_constructor(
    c: &ConstructorMetadata,
    up: &str,
    rules: &Rules,
    not_carried: &mut Vec<String>,
    rs: &mut String,
    statics: &mut Vec<String>,
) -> Result<()> {
    let at = format!("Marmot.{}", c.name);
    if c.is_async {
        bail!("unsupported async constructor: no `__ffi_` wrapper for constructors");
    }
    if !matches!(c.inputs.first(), Some(p) if p.name == "root_path" && p.ty == Type::String) {
        bail!("first parameter is not `root_path: String`: no registry key");
    }
    if c.inputs.iter().any(|p| p.name == "owner_port") {
        bail!("upstream parameter `owner_port` collides with the registry's");
    }
    if !matches!(&c.throws, Some(Type::Enum { name, .. }) if name == "MarmotKitError") {
        bail!("does not throw MarmotKitError, the registry's error");
    }
    let dart = match (c.name.as_str(), dart_name(&c.name)) {
        ("new", _) => "newInstance".to_string(),
        (n, DartName::Plain) => camel(n),
        _ => bail!("constructor name is a Dart keyword: no rule for its static"),
    };
    let Params { decls, args, .. } = params(&at, &c.inputs, rules, false, not_carried)?;
    let f = format!("marmot_{}", c.name);
    // The registry key is taken from a copy: the constructor call moves `root_path`.
    writeln!(
        rs,
        "\npub fn {f}({}, owner_port: i64) -> Result<Marmot, MarmotKitError> {{\n    let root = root_path.clone();\n    crate::api::runtime::open(&root, owner_port, || Ok(Arc::<{up}>::from({up}::{}({args})?)))\n}}",
        decls.join(", "),
        c.name
    )
    .unwrap();
    let (mut sig, mut pass) = (Vec::new(), Vec::new());
    for p in &c.inputs {
        let n = camel(&p.name);
        let required = if matches!(p.ty, Type::Optional { .. }) {
            ""
        } else {
            "required "
        };
        sig.push(format!("{required}{} {n}", dart_ty(&p.ty)?));
        pass.push(format!("{n}: {n}"));
    }
    let mut d = String::new();
    docs(&mut d, "  ", &c.docstring);
    write!(
        d,
        "  static Future<Marmot> {dart}({{{}}}) =>\n      registered('Marmot.{dart}', (ownerPort) => {}({}, ownerPort: ownerPort));",
        sig.join(", "),
        camel(&f),
        pass.join(", ")
    )
    .unwrap();
    statics.push(d);
    Ok(())
}

/// `objects.rs` (every upstream object with its constructors and methods), `constructors.rs`
/// (`Marmot`'s constructors) and `functions.rs`.
pub fn emit(s: &Surface, rules: &Rules, tag: &str, lists: &Lists) -> Result<Emitted> {
    const FN: &str = "free function without a callback";
    const CTOR: &str = "no-arg handle constructor";
    let fn_lists = [
        ("SYNC_FUNCTIONS", lists.sync_functions),
        ("ASYNC_FUNCTIONS", lists.async_functions),
    ];
    let ctor_lists = [
        ("SYNC_CONSTRUCTORS", lists.sync_constructors),
        ("ASYNC_CONSTRUCTORS", lists.async_constructors),
    ];
    let (mut fns_met, mut ctors_met) = (BTreeSet::new(), BTreeSet::new());
    let holders = input_only(s);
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
    let mut ctors_rs = header(tag);
    ctors_rs.push_str("// `Marmot`'s constructors, each through the hot-restart registry. Dart reaches them through the\n// `Marmot` statics in objects.dart (declared through `dart_code` in objects.rs), which pass the\n// calling isolate's owner port.\n");
    let marmot_ctors = || s.constructors.iter().filter(|c| c.self_name == "Marmot");
    uses(
        &mut ctors_rs,
        adapters(marmot_ctors().flat_map(|c| &c.inputs))?,
    );
    ctors_rs.push_str("use super::objects::Marmot;\n");
    for x in &s.objects {
        let up = upstream_path(&x.module_path, &x.name);
        let sub = is_subscription(&x.name);
        writeln!(o).unwrap();
        docs(&mut o, "", &x.docstring);
        let mut statics = Vec::new();
        if x.name == "Marmot" {
            for c in marmot_ctors() {
                marmot_constructor(c, &up, rules, &mut not_carried, &mut ctors_rs, &mut statics)
                    .with_context(|| format!("in `Marmot.{}`", c.name))?;
            }
        }
        let attr = if statics.is_empty() {
            "opaque".to_string()
        } else {
            format!("opaque, dart_code = {:?}", statics.join("\n\n"))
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
            .filter(|c| c.self_name == x.name && x.name != "Marmot")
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
            if c.name == "new" && c.inputs.is_empty() {
                if is_sync(CTOR, &at, ctor_lists)? {
                    o.push_str("    #[frb(sync)]\n");
                }
                ctors_met.insert(at.clone());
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
        // One with a callback stays async: upstream may block on Dart while it runs.
        if !has_callback(&x.inputs, &holders) {
            if is_sync(FN, at, fn_lists)? {
                f.push_str("#[frb(sync)]\n");
            }
            fns_met.insert(at.clone());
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
    for l in fn_lists {
        stale(FN, l, &fns_met)?;
    }
    for l in ctor_lists {
        stale(CTOR, l, &ctors_met)?;
    }
    Ok(Emitted {
        files: vec![
            ("objects.rs", o),
            ("constructors.rs", ctors_rs),
            ("functions.rs", f),
        ],
        defaults_not_carried: not_carried,
        dart_renamed: renamed,
    })
}
