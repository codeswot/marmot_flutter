use bridgegen::classify::classify;
use bridgegen::emit_types::emit;
use bridgegen::load::Surface;
use uniffi_meta::{
    EnumMetadata, EnumShape, FieldMetadata, LiteralMetadata, ObjectImpl, ObjectMetadata, Radix,
    RecordMetadata, Type, VariantMetadata,
};

const M: &str = "marmot_uniffi";

fn surface() -> Surface {
    let object = |name: &str| ObjectMetadata {
        module_path: M.into(),
        name: name.into(),
        remote: false,
        imp: ObjectImpl::CallbackTrait,
        docstring: None,
    };
    let field = |name: &str| FieldMetadata {
        name: name.into(),
        ty: Type::Boolean,
        default: None,
        docstring: None,
    };
    let variant = |name: &str| VariantMetadata {
        name: name.into(),
        discr: None,
        fields: vec![],
        docstring: None,
    };
    Surface {
        callback_traits: vec![object("ExternalAccountSignerFfi"), object("SecretStore")],
        records: vec![RecordMetadata {
            module_path: M.into(),
            name: "Rule".into(),
            remote: false,
            fields: vec![field("required"), field("is_set")],
            docstring: None,
        }],
        enums: vec![EnumMetadata {
            module_path: M.into(),
            name: "Kind".into(),
            shape: EnumShape::Enum,
            remote: false,
            variants: vec![variant("Enum"), variant("Boolean")],
            discr_type: None,
            non_exhaustive: false,
            docstring: None,
        }],
        ..Default::default()
    }
}

#[test]
fn dart_builtin_field_keeps_its_name() {
    let s = surface();
    let e = emit(&s, &classify(&s).unwrap(), "v0.20.0").unwrap();
    let types = &e.files.iter().find(|(n, _)| *n == "types.rs").unwrap().1;
    assert!(
        types.contains("    #[frb(name = \"required\")]\n    pub required: bool,"),
        "{types}"
    );
    assert!(!types.contains("name = \"is_set\""), "{types}");
}

#[test]
fn dart_reserved_word_is_listed() {
    let s = surface();
    let e = emit(&s, &classify(&s).unwrap(), "v0.20.0").unwrap();
    assert_eq!(e.dart_renamed, vec!["Kind::Enum -> enum_".to_string()]);
}

#[test]
fn u64_default_is_carried() {
    let mut s = surface();
    s.records[0].fields.push(FieldMetadata {
        name: "draft_bytes".into(),
        ty: Type::UInt64,
        default: Some(LiteralMetadata::UInt(0, Radix::Decimal, Type::UInt64)),
        docstring: None,
    });
    let e = emit(&s, &classify(&s).unwrap(), "v0.20.0").unwrap();
    let types = &e.files.iter().find(|(n, _)| *n == "types.rs").unwrap().1;
    assert!(
        types.contains("    #[frb(default = 0)]\n    pub draft_bytes: u64,"),
        "{types}"
    );
    assert!(
        e.defaults_not_carried.is_empty(),
        "{:?}",
        e.defaults_not_carried
    );
}
