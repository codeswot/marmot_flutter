use bridgegen::load::load;
use camino::Utf8PathBuf;

#[test]
fn load_counts_match_v0_20_0() {
    let lib = std::env::var("MARMOT_LIB").expect("set MARMOT_LIB to the host build of rust/");
    let s = load(&Utf8PathBuf::from(lib)).unwrap();
    assert_eq!(s.objects.len(), 29);
    assert_eq!(s.callback_traits.len(), 2);
    assert_eq!(s.methods.len(), 470);
    assert_eq!(s.methods.iter().filter(|m| m.self_name == "Marmot").count(), 402);
    assert_eq!(s.constructors.len(), 9);
    assert_eq!(s.functions.len(), 5);
    assert_eq!(s.records.len(), 280);
    assert_eq!(s.enums.len(), 157);
}

mod routing {
    use bridgegen::load::route;
    use uniffi_meta::{Metadata, NamespaceMetadata, ObjectTraitImplMetadata, Type, UdlFile};

    fn ns(c: &str) -> Metadata {
        Metadata::Namespace(NamespaceMetadata { crate_name: c.into(), name: c.into() })
    }

    #[test]
    fn marmot_namespace_accepted() {
        assert!(route(vec![ns("marmot_uniffi")]).is_ok());
    }

    #[test]
    fn unexpected_variants_are_named_errors() {
        let e = route(vec![ns("marmot_uniffi_other")]).err().unwrap().to_string();
        assert!(e.contains("Namespace"), "{e}");
        let udl = Metadata::UdlFile(UdlFile { module_path: "marmot_uniffi".into(), namespace: "x".into(), file_stub: "x".into() });
        assert!(route(vec![udl]).err().unwrap().to_string().contains("UdlFile"));
        let t = Metadata::ObjectTraitImpl(ObjectTraitImplMetadata { ty: Type::Record { module_path: "marmot_uniffi".into(), name: "R".into() }, trait_name: "T".into(), tr_module_path: None });
        assert!(route(vec![t]).err().unwrap().to_string().contains("ObjectTraitImpl"));
    }
}
