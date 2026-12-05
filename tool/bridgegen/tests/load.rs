use bridgegen::load::load;
use camino::Utf8PathBuf;

// Counts are checked against the committed api/surface.txt, which `just generate` rewrites from the same
// metadata: a bump that changes upstream's surface updates both together, so nothing here is version-pinned.
#[test]
fn load_counts_match_committed_surface() {
    let lib = std::env::var("MARMOT_LIB").expect("set MARMOT_LIB to the host build of rust/");
    let s = load(&Utf8PathBuf::from(lib)).unwrap();
    let text = std::fs::read_to_string(concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/../../api/surface.txt"
    ))
    .unwrap();
    let n = |f: &dyn Fn(&str) -> bool| text.lines().filter(|l| f(l)).count();
    let kw = |k: &'static str| move |l: &str| l.split(' ').next() == Some(k);
    assert!(
        !s.objects.is_empty() && !s.methods.is_empty() && !s.records.is_empty(),
        "empty surface"
    );
    assert_eq!(s.objects.len(), n(&kw("object")), "objects");
    assert_eq!(
        s.callback_traits.len(),
        n(&kw("callback_trait")),
        "callback traits"
    );
    assert_eq!(s.methods.len() + s.functions.len(), n(&kw("fn")), "fns");
    assert_eq!(
        s.methods.iter().filter(|m| m.self_name == "Marmot").count(),
        n(&|l| l.starts_with("fn Marmot.")),
        "Marmot methods"
    );
    assert_eq!(s.constructors.len(), n(&kw("ctor")), "constructors");
    assert_eq!(s.records.len(), n(&kw("record")), "records");
    assert_eq!(
        s.enums.len(),
        n(&kw("enum")) + n(&kw("error_enum")),
        "enums"
    );
}

mod routing {
    use bridgegen::load::route;
    use uniffi_meta::{Metadata, NamespaceMetadata, ObjectTraitImplMetadata, Type, UdlFile};

    fn ns(c: &str) -> Metadata {
        Metadata::Namespace(NamespaceMetadata {
            crate_name: c.into(),
            name: c.into(),
        })
    }

    #[test]
    fn marmot_namespace_accepted() {
        assert!(route(vec![ns("marmot_uniffi")]).is_ok());
    }

    #[test]
    fn unexpected_variants_are_named_errors() {
        let e = route(vec![ns("marmot_uniffi_other")])
            .err()
            .unwrap()
            .to_string();
        assert!(e.contains("Namespace"), "{e}");
        let udl = Metadata::UdlFile(UdlFile {
            module_path: "marmot_uniffi".into(),
            namespace: "x".into(),
            file_stub: "x".into(),
        });
        assert!(route(vec![udl])
            .err()
            .unwrap()
            .to_string()
            .contains("UdlFile"));
        let t = Metadata::ObjectTraitImpl(ObjectTraitImplMetadata {
            ty: Type::Record {
                module_path: "marmot_uniffi".into(),
                name: "R".into(),
            },
            trait_name: "T".into(),
            tr_module_path: None,
        });
        assert!(route(vec![t])
            .err()
            .unwrap()
            .to_string()
            .contains("ObjectTraitImpl"));
    }
}
