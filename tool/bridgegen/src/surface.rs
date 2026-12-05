use crate::load::Surface;
use std::fmt::Write;
use uniffi_meta::{EnumShape, FieldMetadata, FnParamMetadata, ObjectImpl, Type};

fn ty(t: &Type) -> String {
    match t {
        Type::UInt8 => "u8".into(),
        Type::Int8 => "i8".into(),
        Type::UInt16 => "u16".into(),
        Type::Int16 => "i16".into(),
        Type::UInt32 => "u32".into(),
        Type::Int32 => "i32".into(),
        Type::UInt64 => "u64".into(),
        Type::Int64 => "i64".into(),
        Type::Float32 => "f32".into(),
        Type::Float64 => "f64".into(),
        Type::Boolean => "bool".into(),
        Type::String => "String".into(),
        Type::Bytes => "Bytes".into(),
        Type::Timestamp => "Timestamp".into(),
        Type::Duration => "Duration".into(),
        Type::Object { name, imp, .. } => match imp {
            ObjectImpl::Struct => name.clone(),
            ObjectImpl::Trait => format!("dyn {name}"),
            ObjectImpl::CallbackTrait => format!("callback {name}"),
        },
        Type::Record { name, .. }
        | Type::Enum { name, .. }
        | Type::CallbackInterface { name, .. } => name.clone(),
        Type::Optional { inner_type } => format!("{}?", ty(inner_type)),
        Type::Sequence { inner_type } => format!("[{}]", ty(inner_type)),
        Type::Map {
            key_type,
            value_type,
        } => format!("{{{}: {}}}", ty(key_type), ty(value_type)),
        Type::Custom { name, builtin, .. } => format!("{name}={}", ty(builtin)),
    }
}

fn params(ps: &[FnParamMetadata]) -> String {
    ps.iter()
        .map(|p| format!("{}: {}", p.name, ty(&p.ty)))
        .collect::<Vec<_>>()
        .join(", ")
}

fn tail(is_async: bool, ret: &Option<Type>, throws: &Option<Type>) -> String {
    let mut s = String::new();
    if is_async {
        s.push_str(" async");
    }
    if let Some(r) = ret {
        write!(s, " -> {}", ty(r)).unwrap();
    }
    if let Some(t) = throws {
        write!(s, " throws {}", ty(t)).unwrap();
    }
    s
}

fn fields(fs: &[FieldMetadata]) -> String {
    fs.iter()
        .map(|f| {
            if f.name.is_empty() {
                ty(&f.ty)
            } else {
                format!("{}: {}", f.name, ty(&f.ty))
            }
        })
        .collect::<Vec<_>>()
        .join(", ")
}

/// Deterministic: input is already sorted by `load`; variants/fields keep declaration order.
pub fn render(s: &Surface) -> String {
    let mut o = String::new();
    for x in &s.objects {
        writeln!(o, "object {}", x.name).unwrap();
    }
    for x in &s.callback_traits {
        writeln!(o, "callback_trait {}", x.name).unwrap();
    }
    for x in &s.constructors {
        writeln!(
            o,
            "ctor {}.{}({}){}",
            x.self_name,
            x.name,
            params(&x.inputs),
            tail(x.is_async, &None, &x.throws)
        )
        .unwrap();
    }
    for x in &s.functions {
        writeln!(
            o,
            "fn {}({}){}",
            x.name,
            params(&x.inputs),
            tail(x.is_async, &x.return_type, &x.throws)
        )
        .unwrap();
    }
    for x in &s.methods {
        writeln!(
            o,
            "fn {}.{}({}){}",
            x.self_name,
            x.name,
            params(&x.inputs),
            tail(x.is_async, &x.return_type, &x.throws)
        )
        .unwrap();
    }
    for x in &s.trait_methods {
        writeln!(
            o,
            "trait_fn {}.{}({}){}",
            x.trait_name,
            x.name,
            params(&x.inputs),
            tail(x.is_async, &x.return_type, &x.throws)
        )
        .unwrap();
    }
    for x in &s.records {
        writeln!(o, "record {} {{ {} }}", x.name, fields(&x.fields)).unwrap();
    }
    for x in &s.enums {
        let kind = match x.shape {
            EnumShape::Enum => "enum",
            EnumShape::Error { flat: true } => "error_enum flat",
            EnumShape::Error { flat: false } => "error_enum",
        };
        let vs = x
            .variants
            .iter()
            .map(|v| {
                match (
                    v.fields.is_empty(),
                    v.fields.iter().all(|f| f.name.is_empty()),
                ) {
                    (true, _) => v.name.clone(),
                    (false, true) => format!("{}({})", v.name, fields(&v.fields)),
                    (false, false) => format!("{} {{ {} }}", v.name, fields(&v.fields)),
                }
            })
            .collect::<Vec<_>>()
            .join(", ");
        writeln!(o, "{kind} {} {{ {vs} }}", x.name).unwrap();
    }
    for x in &s.custom_types {
        writeln!(o, "custom_type {}={}", x.name, ty(&x.builtin)).unwrap();
    }
    o
}
