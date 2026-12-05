use bridgegen::classify::classify;
use bridgegen::emit_types::emit;
use bridgegen::load::Surface;
use uniffi_meta::{
    EnumMetadata, EnumShape, FieldMetadata, FnParamMetadata, LiteralMetadata, MethodMetadata,
    ObjectImpl, ObjectMetadata, Radix, RecordMetadata, TraitMethodMetadata, Type, VariantMetadata,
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

fn store_t() -> Type {
    Type::Optional {
        inner_type: Box::new(Type::Object {
            module_path: M.into(),
            name: "SecretStore".into(),
            imp: ObjectImpl::CallbackTrait,
        }),
    }
}

fn rule_t() -> Type {
    Type::Record {
        module_path: M.into(),
        name: "Rule".into(),
    }
}

fn takes_rule(is_async: bool) -> MethodMetadata {
    MethodMetadata {
        module_path: M.into(),
        self_name: "Marmot".into(),
        name: "configure".into(),
        is_async,
        inputs: vec![FnParamMetadata::simple("rule", rule_t())],
        return_type: None,
        throws: None,
        takes_self_by_arc: false,
        checksum: None,
        docstring: None,
    }
}

/// `Rule` gains an optional store field and is a sync argument; `StoreError` is what a store
/// callback throws.
fn with_store_field() -> Surface {
    let mut s = surface();
    s.records[0].fields.push(FieldMetadata {
        name: "secret_store".into(),
        ty: store_t(),
        default: None,
        docstring: None,
    });
    s.methods.push(takes_rule(false));
    s.enums.push(EnumMetadata {
        module_path: M.into(),
        name: "StoreError".into(),
        shape: EnumShape::Error { flat: false },
        remote: false,
        variants: vec![VariantMetadata {
            name: "Locked".into(),
            discr: None,
            fields: vec![FieldMetadata {
                name: "details".into(),
                ty: Type::String,
                default: None,
                docstring: None,
            }],
            docstring: None,
        }],
        discr_type: None,
        non_exhaustive: false,
        docstring: None,
    });
    s.trait_methods.push(TraitMethodMetadata {
        module_path: M.into(),
        trait_name: "SecretStore".into(),
        index: 0,
        name: "load_secret".into(),
        is_async: false,
        inputs: vec![],
        return_type: Some(Type::String),
        throws: Some(Type::Enum {
            module_path: M.into(),
            name: "StoreError".into(),
        }),
        takes_self_by_arc: false,
        checksum: None,
        docstring: None,
    });
    s
}

fn types(s: &Surface) -> String {
    let e = emit(s, &classify(s).unwrap(), "v0.20.0").unwrap();
    e.files
        .into_iter()
        .find(|(n, _)| *n == "types.rs")
        .unwrap()
        .1
}

#[test]
fn callback_field_is_an_explicit_handle_read_without_a_move() {
    let t = types(&with_store_field());
    assert!(
        t.contains("    pub secret_store: Option<RustAutoOpaque<DartSecretStore>>,"),
        "{t}"
    );
    assert!(
        t.contains("secret_store: v.secret_store.map(|v| Arc::new(v.blocking_read().clone()) as Arc<dyn upstream::SecretStore>),"),
        "{t}"
    );
    assert!(
        t.contains("use crate::frb_generated::RustAutoOpaque;\nuse std::sync::Arc;"),
        "{t}"
    );
}

#[test]
fn what_a_callback_throws_converts_to_upstream() {
    let t = types(&with_store_field());
    assert!(
        t.contains("impl From<StoreError> for upstream::StoreError {"),
        "{t}"
    );
}

#[test]
fn callback_record_as_async_argument_errors() {
    let mut s = with_store_field();
    s.methods[0] = takes_rule(true);
    let e = format!(
        "{:#}",
        emit(&s, &classify(&s).unwrap(), "v0.20.0").err().unwrap()
    );
    assert!(e.contains("`Rule`") && e.contains("blocking_read"), "{e}");
}

#[test]
fn records_are_freezed() {
    // Plain fields: a Mirror record.
    let mirror = types(&surface());
    assert!(
        mirror.contains(
            "#[frb(mirror(Rule))]\n#[frb(dart_metadata = (\"freezed\"))]\npub struct _Rule {"
        ),
        "{mirror}"
    );
    // A callback field: an Owned record.
    let owned = types(&with_store_field());
    assert!(
        owned.contains(
            "#[frb(non_opaque)]\n#[frb(dart_metadata = (\"freezed\"))]\npub struct Rule {"
        ),
        "{owned}"
    );
}
