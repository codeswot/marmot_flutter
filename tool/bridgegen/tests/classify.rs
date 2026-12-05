use bridgegen::classify::{classify, upstream_path, TypeRule};
use bridgegen::load::Surface;
use uniffi_meta::{
    EnumMetadata, EnumShape, FieldMetadata, ObjectImpl, ObjectMetadata, RecordMetadata, Type,
    VariantMetadata,
};

const M: &str = "marmot_uniffi";

fn field(name: &str, ty: Type) -> FieldMetadata {
    FieldMetadata {
        name: name.into(),
        ty,
        default: None,
        docstring: None,
    }
}
fn record(name: &str, fields: Vec<FieldMetadata>) -> RecordMetadata {
    RecordMetadata {
        module_path: M.into(),
        name: name.into(),
        remote: false,
        fields,
        docstring: None,
    }
}
fn variant(name: &str, fields: Vec<FieldMetadata>) -> VariantMetadata {
    VariantMetadata {
        name: name.into(),
        discr: None,
        fields,
        docstring: None,
    }
}
fn enm(name: &str, variants: Vec<VariantMetadata>) -> EnumMetadata {
    EnumMetadata {
        module_path: M.into(),
        name: name.into(),
        shape: EnumShape::Enum,
        remote: false,
        variants,
        discr_type: None,
        non_exhaustive: false,
        docstring: None,
    }
}
fn object(name: &str, imp: ObjectImpl) -> ObjectMetadata {
    ObjectMetadata {
        module_path: M.into(),
        name: name.into(),
        remote: false,
        imp,
        docstring: None,
    }
}
fn rec_t(name: &str) -> Type {
    Type::Record {
        module_path: M.into(),
        name: name.into(),
    }
}
fn enum_t(name: &str) -> Type {
    Type::Enum {
        module_path: M.into(),
        name: name.into(),
    }
}
fn opt(t: Type) -> Type {
    Type::Optional {
        inner_type: Box::new(t),
    }
}
fn seq(t: Type) -> Type {
    Type::Sequence {
        inner_type: Box::new(t),
    }
}
/// Upstream's two callback traits, which every valid surface has.
fn with_callbacks(mut s: Surface) -> Surface {
    s.callback_traits = vec![
        object("ExternalAccountSignerFfi", ObjectImpl::CallbackTrait),
        object("SecretStore", ObjectImpl::CallbackTrait),
    ];
    s
}

#[test]
fn flat_enum_is_mirror() {
    let s = with_callbacks(Surface {
        enums: vec![enm(
            "Policy",
            vec![variant("A", vec![]), variant("B", vec![])],
        )],
        ..Default::default()
    });
    assert_eq!(classify(&s).unwrap()["Policy"], TypeRule::Mirror);
}

#[test]
fn enum_with_named_fields_is_owned() {
    let s = with_callbacks(Surface {
        enums: vec![enm(
            "Err",
            vec![
                variant("Busy", vec![]),
                variant("Bad", vec![field("details", Type::String)]),
            ],
        )],
        ..Default::default()
    });
    assert_eq!(classify(&s).unwrap()["Err"], TypeRule::Owned);
}

#[test]
fn record_containing_owned_enum_is_owned() {
    let s = with_callbacks(Surface {
        enums: vec![enm(
            "Ev",
            vec![variant("X", vec![field("n", Type::UInt32)])],
        )],
        records: vec![
            record("Plain", vec![field("a", Type::String)]),
            record("Wrap", vec![field("ev", enum_t("Ev"))]),
        ],
        ..Default::default()
    });
    let r = classify(&s).unwrap();
    assert_eq!(r["Wrap"], TypeRule::Owned);
    assert_eq!(r["Plain"], TypeRule::Mirror);
}

#[test]
fn owned_propagates_through_option_and_sequence() {
    let s = with_callbacks(Surface {
        enums: vec![enm(
            "Ev",
            vec![variant("X", vec![field("n", Type::UInt32)])],
        )],
        records: vec![
            // Declared before what it depends on: the fixed point must not depend on order.
            record("Outer", vec![field("inner", opt(rec_t("Mid")))]),
            record("Mid", vec![field("evs", seq(enum_t("Ev")))]),
        ],
        ..Default::default()
    });
    let r = classify(&s).unwrap();
    assert_eq!(r["Mid"], TypeRule::Owned);
    assert_eq!(r["Outer"], TypeRule::Owned);
}

#[test]
fn record_with_callback_field_is_owned() {
    let store = Type::Object {
        module_path: M.into(),
        name: "SecretStore".into(),
        imp: ObjectImpl::CallbackTrait,
    };
    let s = with_callbacks(Surface {
        records: vec![record(
            "MarmotOptions",
            vec![
                field("client_name", opt(Type::String)),
                field("secret_store", opt(store)),
            ],
        )],
        ..Default::default()
    });
    let r = classify(&s).unwrap();
    assert_eq!(r["MarmotOptions"], TypeRule::Owned);
    assert_eq!(r["SecretStore"], TypeRule::Callback);
}

#[test]
fn unknown_callback_trait_errors() {
    let mut s = with_callbacks(Surface::default());
    s.callback_traits
        .push(object("PushNotifier", ObjectImpl::CallbackTrait));
    let e = classify(&s).unwrap_err().to_string();
    assert!(e.contains("PushNotifier"), "{e}");
}

#[test]
fn tuple_variant_errors() {
    let s = with_callbacks(Surface {
        enums: vec![enm(
            "Shape",
            vec![variant("Circle", vec![field("", Type::Float64)])],
        )],
        ..Default::default()
    });
    let e = classify(&s).unwrap_err().to_string();
    assert!(e.contains("Shape"), "{e}");
}

#[test]
fn paths_follow_module() {
    assert_eq!(
        upstream_path("marmot_uniffi::conversions::account", "AccountSummaryFfi"),
        "upstream::conversions::AccountSummaryFfi"
    );
    assert_eq!(
        upstream_path("marmot_uniffi::subscriptions", "EventsSubscription"),
        "upstream::subscriptions::EventsSubscription"
    );
    assert_eq!(upstream_path("marmot_uniffi", "Marmot"), "upstream::Marmot");
}

#[test]
fn real_classification_v0_20_0() {
    let lib = std::env::var("MARMOT_LIB").expect("set MARMOT_LIB to the host build of rust/");
    let r = classify(&bridgegen::load::load(&camino::Utf8PathBuf::from(lib)).unwrap()).unwrap();
    for n in ["MarmotKitError", "MarmotEventFfi", "MarmotOptions"] {
        assert_eq!(r[n], TypeRule::Owned, "{n}");
    }
    let count = |rule| r.values().filter(|v| **v == rule).count();
    eprintln!(
        "mirror {} owned {} opaque {} callback {}",
        count(TypeRule::Mirror),
        count(TypeRule::Owned),
        count(TypeRule::Opaque),
        count(TypeRule::Callback)
    );
}
