use bridgegen::coverage::{compare, count_dart_symbols};
use bridgegen::load::Surface;
use uniffi_meta::{ConstructorMetadata, FnMetadata, MethodMetadata, TraitMethodMetadata};

const M: &str = "marmot_uniffi";
const REFERENCE: &str = include_str!("fixtures/api-reference.md");

fn surface() -> Surface {
    Surface {
        methods: vec![MethodMetadata {
            module_path: M.into(),
            self_name: "Marmot".into(),
            name: "list_accounts".into(),
            is_async: false,
            inputs: vec![],
            return_type: None,
            throws: None,
            takes_self_by_arc: false,
            checksum: None,
            docstring: None,
        }],
        constructors: vec![ConstructorMetadata {
            module_path: M.into(),
            self_name: "Marmot".into(),
            name: "new_with_configuration".into(),
            is_async: false,
            inputs: vec![],
            throws: None,
            checksum: None,
            docstring: None,
        }],
        functions: vec![FnMetadata {
            module_path: M.into(),
            name: "parse_media_imeta_tag".into(),
            is_async: false,
            inputs: vec![],
            return_type: None,
            throws: None,
            checksum: None,
            docstring: None,
        }],
        trait_methods: vec![TraitMethodMetadata {
            module_path: M.into(),
            trait_name: "SecretStore".into(),
            index: 0,
            name: "load_secret".into(),
            is_async: false,
            inputs: vec![],
            return_type: None,
            throws: None,
            takes_self_by_arc: false,
            checksum: None,
            docstring: None,
        }],
        ..Default::default()
    }
}

#[test]
fn coverage_matches_reference() {
    compare(REFERENCE, &surface()).unwrap();
}

#[test]
fn reference_extra_name_fails_naming_it() {
    let r = format!("{REFERENCE}\n### `Marmot::brand_new_method`\n");
    let e = compare(&r, &surface()).unwrap_err().to_string();
    assert!(e.contains("Marmot::brand_new_method"), "{e}");
}

#[test]
fn surface_extra_name_fails_naming_it() {
    let mut s = surface();
    s.methods[0].name = "renamed".into();
    let e = compare(REFERENCE, &s).unwrap_err().to_string();
    assert!(
        e.contains("Marmot::renamed") && e.contains("Marmot::list_accounts"),
        "{e}"
    );
}

#[test]
fn dart_symbol_count_includes_sync_and_async_functions() {
    let src = "import 'x.dart';\n\nint syncFn() => 1;\nFuture<int> asyncFn() => x;\nStream<int> streamFn() => x;\nMarmotDeploymentFfi sync2({\n  required int a,\n}) => y;\ntypedef F = void Function();\nfinal x = foo(1);\nclass A {\n  int member() => 1;\n  Future<void> m() => x;\n}\nextension E on A {}\n";
    // 4 functions + class + extension; not the import, typedef, final, or members.
    assert_eq!(count_dart_symbols(src), 6);
}
