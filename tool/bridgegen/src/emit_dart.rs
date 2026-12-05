use crate::emit_types::{adapter, header};
use crate::load::Surface;
use anyhow::{bail, Context, Result};
use std::fmt::Write;
use uniffi_meta::{FnParamMetadata, MethodMetadata, ObjectImpl, Type};

/// `snake_case` -> `lowerCamelCase`, the spelling frb gives the Dart method.
pub(crate) fn camel(s: &str) -> String {
    let mut out = String::new();
    for (i, w) in s.split('_').enumerate() {
        let mut c = w.chars();
        if let Some(f) = c.next() {
            out.extend(if i == 0 {
                f.to_lowercase().collect::<Vec<_>>()
            } else {
                f.to_uppercase().collect()
            });
            out.push_str(c.as_str());
        }
    }
    out
}

/// The Dart type frb gives `t` (primitive sequences are typed lists, except 64-bit ones: `List<int>`).
pub(crate) fn dart_ty(t: &Type) -> Result<String> {
    Ok(match t {
        // 64-bit too: flutter_rust_bridge.yaml sets `type_64bit_int`.
        Type::UInt8
        | Type::Int8
        | Type::UInt16
        | Type::Int16
        | Type::UInt32
        | Type::Int32
        | Type::UInt64
        | Type::Int64 => "int".into(),
        Type::Float32 | Type::Float64 => "double".into(),
        Type::Boolean => "bool".into(),
        Type::String => "String".into(),
        Type::Bytes => "Uint8List".into(),
        Type::Record { name, .. }
        | Type::Enum { name, .. }
        | Type::Object {
            name,
            imp: ObjectImpl::Struct,
            ..
        } => name.clone(),
        Type::Object {
            name,
            imp: ObjectImpl::CallbackTrait,
            ..
        } => adapter(name)?.into(),
        Type::Optional { inner_type } => format!("{}?", dart_ty(inner_type)?),
        Type::Sequence { inner_type } => match **inner_type {
            Type::UInt8 => "Uint8List".into(),
            Type::Int8 => "Int8List".into(),
            Type::UInt16 => "Uint16List".into(),
            Type::Int16 => "Int16List".into(),
            Type::UInt32 => "Uint32List".into(),
            Type::Int32 => "Int32List".into(),
            Type::Float32 => "Float32List".into(),
            Type::Float64 => "Float64List".into(),
            _ => format!("List<{}>", dart_ty(inner_type)?),
        },
        Type::Map { value_type, .. } => format!("Map<String, {}>", dart_ty(value_type)?),
        other => bail!("no Dart spelling for {other:?}"),
    })
}

/// `Stream<T>` item type of a receive method: its `Option<T>` payload.
fn item(m: &MethodMetadata) -> Result<String> {
    match &m.return_type {
        Some(Type::Optional { inner_type }) => dart_ty(inner_type),
        _ => bail!("`{}.{}` does not return Option", m.self_name, m.name),
    }
}

fn subscription_ext(
    o: &mut String,
    name: &str,
    next: Option<&MethodMetadata>,
    next_update: Option<&MethodMetadata>,
) -> Result<()> {
    writeln!(o, "\nextension {name}Watch on {name} {{").unwrap();
    for (m, dart) in [(next, "watch"), (next_update, "watchUpdates")] {
        let Some(m) = m else { continue };
        if !o.ends_with("{\n") {
            o.push('\n');
        }
        let t = item(m)?;
        writeln!(
            o,
            "  /// Every `{}` result until the stream is cancelled or the subscription ends. An error from\n  /// `{}` is delivered to the stream, which then ends. Cancelling the listener cancels the subscription.\n  Stream<{t}> {dart}() => watchStream<{name}, {t}>(() async => this, (s) => s.cancel(), (s) => s.{}());",
            camel(&m.name),
            camel(&m.name),
            camel(&m.name)
        )
        .unwrap();
    }
    o.push_str("}\n");
    Ok(())
}

fn marmot_watch(o: &mut String, s: &Surface) -> Result<()> {
    let mut body = String::new();
    for m in s
        .methods
        .iter()
        .filter(|m| m.self_name == "Marmot" && m.name.starts_with("subscribe_"))
    {
        let Some(Type::Object { name: sub, .. }) = &m.return_type else {
            bail!("`Marmot.{}` does not return a subscription", m.name)
        };
        let Some(next) = s
            .methods
            .iter()
            .find(|n| n.self_name == *sub && n.name == "next")
        else {
            continue;
        };
        let watch = format!(
            "watch{}",
            camel(&format!("_{}", &m.name["subscribe_".len()..]))
        );
        if s.methods
            .iter()
            .any(|x| x.self_name == "Marmot" && camel(&x.name) == watch)
        {
            bail!("generated `{watch}` collides with an upstream Marmot method");
        }
        let (mut req, mut opt, mut args) = (Vec::new(), Vec::new(), Vec::new());
        for FnParamMetadata { name, ty, .. } in &m.inputs {
            let n = camel(name);
            args.push(format!("{n}: {n}"));
            match ty {
                Type::Optional { .. } => opt.push(format!("{} {n}", dart_ty(ty)?)),
                _ => req.push(format!("required {} {n}", dart_ty(ty)?)),
            }
        }
        let params = if m.inputs.is_empty() {
            String::new()
        } else {
            format!(
                "{{{}}}",
                req.into_iter().chain(opt).collect::<Vec<_>>().join(", ")
            )
        };
        let t = item(next)?;
        // Upstream delivers initial state only through `snapshot()` (take-once, before `next()`).
        let snap = s
            .methods
            .iter()
            .find(|n| n.self_name == *sub && n.name == "snapshot")
            .filter(|n| match (&n.return_type, &next.return_type) {
                (
                    Some(Type::Optional { inner_type: a }),
                    Some(Type::Optional { inner_type: b }),
                ) => a == b,
                (Some(a), Some(Type::Optional { inner_type: b })) => a == &**b,
                _ => false,
            });
        let (first, extra) = if snap.is_some() {
            (
                "emits `snapshot()` first, then",
                ", snapshot: (s) => s.snapshot()",
            )
        } else if s
            .methods
            .iter()
            .any(|n| n.self_name == *sub && n.name == "snapshot")
        {
            ("doesn't emit `snapshot()` (its type differs from the stream's; use the subscribe call, `snapshot()` and `.watch()`), only", "")
        } else {
            ("emits", "")
        };
        if !body.is_empty() {
            body.push('\n');
        }
        writeln!(
            body,
            "  /// [{}] then `{sub}.watch()`; {first} every `next()`. Ends on `null`; cancels and disposes the subscription it opened when the listener cancels.\n  Stream<{t}> {watch}({params}) =>\n      watchStream<{sub}, {t}>(() => {}({}), (s) => s.cancel(), (s) => s.next(){extra}, release: (s) => s.dispose());",
            camel(&m.name),
            camel(&m.name),
            args.join(", ")
        )
        .unwrap();
    }
    if !body.is_empty() {
        write!(o, "\nextension MarmotWatch on Marmot {{\n{body}}}\n").unwrap();
    }
    Ok(())
}

/// `watch.g.dart`: `Stream` helpers for every subscription (`watch()` / `watchUpdates()`) and
/// `Marmot.watchX(args)` for every `Marmot.subscribeX(args)` whose subscription has `next`.
pub fn emit(s: &Surface, tag: &str) -> Result<String> {
    let mut o = header(tag);
    o.push_str("// ignore_for_file: unused_import\nimport 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';\nimport 'package:marmot_flutter/src/rust/api/generated/objects.dart';\nimport 'package:marmot_flutter/src/rust/api/generated/types.dart';\nimport 'package:marmot_flutter/src/watch.dart';\n");
    for x in s
        .objects
        .iter()
        .filter(|x| x.name.ends_with("Subscription"))
    {
        let find = |n: &str| {
            s.methods
                .iter()
                .find(|m| m.self_name == x.name && m.name == n)
        };
        let (next, update) = (find("next"), find("next_update"));
        if next.is_some() || update.is_some() {
            subscription_ext(&mut o, &x.name, next, update)?;
        }
    }
    marmot_watch(&mut o, s)?;
    dart_format(&o)
}

/// Runs `dart format` (needs the Dart SDK on PATH). The stdin name places the text at
/// lib/src/generated/watch.g.dart, so the package's language version and formatter settings apply.
fn dart_format(src: &str) -> Result<String> {
    use std::io::Write as _;
    use std::process::{Command, Stdio};
    let name = concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/../../lib/src/generated/watch.g.dart"
    );
    let mut child = Command::new("dart")
        .args(["format", "--stdin-name", name])
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .spawn()
        .context("running `dart format` (is the Dart SDK on PATH?)")?;
    child.stdin.take().unwrap().write_all(src.as_bytes())?;
    let out = child.wait_with_output()?;
    if !out.status.success() {
        bail!(
            "dart format failed on watch.g.dart:\n{}",
            String::from_utf8_lossy(&out.stderr)
        );
    }
    Ok(String::from_utf8(out.stdout)?)
}
