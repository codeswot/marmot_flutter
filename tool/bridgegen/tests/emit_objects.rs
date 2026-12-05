use bridgegen::classify::{classify, TypeRule};
use bridgegen::emit_objects::{emit, Lists};
use bridgegen::load::Surface;
use std::collections::BTreeMap;
use uniffi_meta::{
    ConstructorMetadata, EnumMetadata, EnumShape, FieldMetadata, FnParamMetadata, MethodMetadata,
    ObjectImpl, ObjectMetadata, RecordMetadata, Type, VariantMetadata,
};

const M: &str = "marmot_uniffi";

fn object(name: &str, imp: ObjectImpl) -> ObjectMetadata {
    ObjectMetadata {
        module_path: M.into(),
        name: name.into(),
        remote: false,
        imp,
        docstring: None,
    }
}
fn obj_t(name: &str) -> Type {
    Type::Object {
        module_path: M.into(),
        name: name.into(),
        imp: ObjectImpl::Struct,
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
fn method(
    owner: &str,
    name: &str,
    is_async: bool,
    inputs: Vec<FnParamMetadata>,
    ret: Option<Type>,
    doc: Option<&str>,
) -> MethodMetadata {
    MethodMetadata {
        module_path: M.into(),
        self_name: owner.into(),
        name: name.into(),
        is_async,
        inputs,
        return_type: ret,
        throws: Some(enum_t("MarmotKitError")),
        takes_self_by_arc: false,
        checksum: None,
        docstring: doc.map(Into::into),
    }
}

/// Marmot + EventsSubscription with an Owned error and event, and upstream's two callback traits.
fn fixture() -> (Surface, BTreeMap<String, TypeRule>) {
    let owned = |name: &str| EnumMetadata {
        module_path: M.into(),
        name: name.into(),
        shape: EnumShape::Enum,
        remote: false,
        variants: vec![VariantMetadata {
            name: "Other".into(),
            discr: None,
            fields: vec![FieldMetadata {
                name: "message".into(),
                ty: Type::String,
                default: None,
                docstring: None,
            }],
            docstring: None,
        }],
        discr_type: None,
        non_exhaustive: false,
        docstring: None,
    };
    let s = Surface {
        objects: vec![
            object("EventsSubscription", ObjectImpl::Struct),
            object("Marmot", ObjectImpl::Struct),
        ],
        callback_traits: vec![
            object("ExternalAccountSignerFfi", ObjectImpl::CallbackTrait),
            object("SecretStore", ObjectImpl::CallbackTrait),
        ],
        enums: vec![owned("MarmotEventFfi"), owned("MarmotKitError")],
        methods: vec![
            method(
                "EventsSubscription",
                "next",
                true,
                vec![],
                Some(opt(enum_t("MarmotEventFfi"))),
                None,
            ),
            method(
                "Marmot",
                "list_accounts",
                false,
                vec![],
                Some(Type::Sequence {
                    inner_type: Box::new(Type::String),
                }),
                None,
            ),
            method(
                "Marmot",
                "start",
                true,
                vec![],
                None,
                Some("Start the runtime.\n\nUses `<root>/db` & <root>."),
            ),
            method(
                "Marmot",
                "subscribe_events",
                false,
                vec![],
                Some(obj_t("EventsSubscription")),
                None,
            ),
        ],
        constructors: vec![ConstructorMetadata {
            module_path: M.into(),
            self_name: "Marmot".into(),
            name: "new_with_configuration".into(),
            is_async: false,
            inputs: vec![FnParamMetadata::simple("root_path", Type::String)],
            throws: Some(enum_t("MarmotKitError")),
            checksum: None,
            docstring: None,
        }],
        ..Default::default()
    };
    let rules = classify(&s).unwrap();
    (s, rules)
}

fn objects_rs() -> String {
    let (s, rules) = fixture();
    emit(&s, &rules, "v0.20.0", &Lists::default())
        .unwrap()
        .files
        .into_iter()
        .find(|(n, _)| *n == "objects.rs")
        .unwrap()
        .1
}

#[test]
fn async_method_calls_ffi_wrapper() {
    let o = objects_rs();
    assert!(
        o.contains("pub async fn start(&self) -> Result<(), MarmotKitError>"),
        "{o}"
    );
    // Polled by api/executor.rs, outside any Tokio runtime, so upstream uses its own.
    assert!(o.contains("let inner = self.inner.clone();\n        Ok(crate::api::executor::run(async move { inner.__ffi_start().await }).await?)"), "{o}");
}

#[test]
fn async_args_are_converted_before_moving_to_the_executor() {
    let (mut s, rules) = fixture();
    let mut name = FnParamMetadata::simple("label", Type::String);
    name.by_ref = true;
    s.methods.push(method(
        "Marmot",
        "watch",
        true,
        vec![
            name,
            FnParamMetadata::simple("sub", obj_t("EventsSubscription")),
        ],
        None,
        None,
    ));
    let o = emit(&s, &rules, "v0.20.0", &Lists::default())
        .unwrap()
        .files
        .into_iter()
        .find(|(n, _)| *n == "objects.rs")
        .unwrap()
        .1;
    assert!(
        o.contains("pub async fn watch(&self, label: String, sub: &EventsSubscription)"),
        "{o}"
    );
    assert!(o.contains("let sub = sub.inner.clone();"), "{o}");
    assert!(
        o.contains("async move { inner.__ffi_watch(&label, sub).await }"),
        "{o}"
    );
}

#[test]
fn sync_method_calls_direct() {
    let o = objects_rs();
    // Upstream-sync methods are async in Dart (no `#[frb(sync)]`).
    assert!(
        o.contains("pub fn list_accounts(&self) -> Result<Vec<String>, MarmotKitError>"),
        "{o}"
    );
    assert!(o.contains("self.inner.list_accounts()?"), "{o}");
    assert_eq!(
        o.matches("#[frb(sync)]").count(),
        1,
        "only EventsSubscription.cancel is sync: {o}"
    );
}

#[test]
fn arc_return_wraps_opaque() {
    let o = objects_rs();
    assert!(
        o.contains("pub fn subscribe_events(&self) -> Result<EventsSubscription, MarmotKitError>"),
        "{o}"
    );
    assert!(
        o.contains("impl From<Arc<upstream::EventsSubscription>> for EventsSubscription"),
        "{o}"
    );
    assert!(o.contains("pub struct Marmot {"), "{o}");
}

#[test]
fn receive_method_selects_on_cancel() {
    let o = objects_rs();
    assert!(o.contains("#[frb(sync)]\n    pub fn cancel(&self)"), "{o}");
    assert!(o.contains("tokio::select!"), "{o}");
    assert!(
        o.contains("v = crate::api::executor::run(async move { inner.__ffi_next().await }) =>"),
        "{o}"
    );
    assert!(o.contains("wait_for(|c| *c)"), "{o}");
}

#[test]
fn docs_are_copied() {
    let o = objects_rs();
    assert!(o.contains("    /// Start the runtime.\n    ///\n    /// Uses `<root>/db` & &lt;root&gt;.\n    pub async fn start"), "{o}");
}

#[test]
fn non_string_map_key_in_signature_errors() {
    let (mut s, rules) = fixture();
    let map = Type::Map {
        key_type: Box::new(Type::UInt32),
        value_type: Box::new(Type::String),
    };
    s.methods
        .push(method("Marmot", "counts", false, vec![], Some(map), None));
    let e = format!(
        "{:#}",
        emit(&s, &rules, "v0.20.0", &Lists::default())
            .err()
            .unwrap()
    );
    assert!(e.contains("Marmot.counts") && e.contains("key"), "{e}");
}

#[test]
fn dart_builtin_identifier_keeps_its_name() {
    // frb would otherwise rename `export` to `export_`; Kotlin and Swift spell it `export`.
    let (mut s, rules) = fixture();
    s.methods.push(method(
        "Marmot",
        "export",
        false,
        vec![],
        Some(Type::String),
        None,
    ));
    let o = emit(&s, &rules, "v0.20.0", &Lists::default())
        .unwrap()
        .files
        .into_iter()
        .find(|(n, _)| *n == "objects.rs")
        .unwrap()
        .1;
    assert!(
        o.contains("    #[frb(name = \"export\")]\n    pub fn export(&self)"),
        "{o}"
    );
}

#[test]
fn dart_builtin_parameter_errors() {
    // frb would rename it `set_` and has no attribute for parameters.
    let (mut s, rules) = fixture();
    s.methods.push(method(
        "Marmot",
        "put",
        false,
        vec![FnParamMetadata::simple("set", Type::String)],
        None,
        None,
    ));
    let e = format!(
        "{:#}",
        emit(&s, &rules, "v0.20.0", &Lists::default())
            .err()
            .unwrap()
    );
    assert!(e.contains("Marmot.put") && e.contains("`set`"), "{e}");
}

/// Marmot's constructors take a root, a callback and an optional; one has upstream docs.
fn with_marmot_constructors() -> (Surface, BTreeMap<String, TypeRule>) {
    let (mut s, rules) = fixture();
    let c = &mut s.constructors[0];
    c.docstring =
        Some("Open with any combination of runtime options.\n\nSee [`Marmot::new`].".into());
    let mut store = c.clone();
    store.name = "new_with_secret_store".into();
    store.docstring = None;
    store.inputs.push(FnParamMetadata::simple(
        "secret_store",
        Type::Object {
            module_path: M.into(),
            name: "SecretStore".into(),
            imp: ObjectImpl::CallbackTrait,
        },
    ));
    store
        .inputs
        .push(FnParamMetadata::simple("client_name", opt(Type::String)));
    let mut options = store.clone();
    options.name = "new_with_options".into();
    options.inputs[1].ty = opt(options.inputs[1].ty.clone());
    let mut new = s.constructors[0].clone();
    new.name = "new".into();
    s.constructors.push(store);
    s.constructors.push(options);
    s.constructors.push(new);
    (s, rules)
}

#[test]
fn marmot_constructors_are_internal_functions_with_owner_port() {
    let (s, rules) = with_marmot_constructors();
    let c = emitted(&s, &rules, "constructors.rs");
    assert!(
        c.contains("pub fn marmot_new_with_configuration(root_path: String, owner_port: i64) -> Result<Marmot, MarmotKitError> {\n    let root = root_path.clone();\n    crate::api::runtime::open(&root, owner_port, || Ok(Arc::<upstream::Marmot>::from(upstream::Marmot::new_with_configuration(root_path)?)))\n}"),
        "{c}"
    );
    assert!(
        c.contains("pub fn marmot_new_with_secret_store(root_path: String, secret_store: &DartSecretStore, client_name: Option<String>, owner_port: i64)"),
        "{c}"
    );
    // Borrowed, so one Dart handle serves every open.
    assert!(
        c.contains("upstream::Marmot::new_with_secret_store(root_path, Arc::new(secret_store.clone()) as Arc<dyn upstream::SecretStore>, client_name)"),
        "{c}"
    );
    assert!(
        c.contains("pub fn marmot_new_with_options(root_path: String, secret_store: Option<RustAutoOpaque<DartSecretStore>>, client_name: Option<String>, owner_port: i64)"),
        "{c}"
    );
    assert!(
        c.contains("secret_store.map(|v| Arc::new(v.blocking_read().clone()) as Arc<dyn upstream::SecretStore>)"),
        "{c}"
    );
    assert!(
        c.contains("pub fn marmot_new(root_path: String, owner_port: i64)"),
        "{c}"
    );
    assert!(
        c.contains("use crate::api::callbacks::{DartSecretStore};"),
        "{c}"
    );
    // Marmot's constructors are async in Dart: they open storage.
    assert!(!c.contains("#[frb(sync)]"), "{c}");
    let o = emitted(&s, &rules, "objects.rs");
    assert!(
        !o.contains("pub fn new"),
        "Marmot keeps no frb constructors: {o}"
    );
}

#[test]
fn marmot_statics_keep_upstream_names_and_docs() {
    let (s, rules) = with_marmot_constructors();
    let o = emitted(&s, &rules, "objects.rs");
    let attr = o
        .lines()
        .find(|l| l.starts_with("#[frb(opaque, dart_code = "))
        .unwrap_or_else(|| panic!("no dart_code on Marmot: {o}"));
    // The attribute holds a Rust string literal: `\n` is escaped.
    for want in [
        r#"  /// Open with any combination of runtime options.\n  ///\n  /// See [`Marmot::new`].\n  static Future<Marmot> newWithConfiguration({required String rootPath}) =>\n      registered('Marmot.newWithConfiguration', (ownerPort) => marmotNewWithConfiguration(rootPath: rootPath, ownerPort: ownerPort));"#,
        r#"static Future<Marmot> newWithSecretStore({required String rootPath, required DartSecretStore secretStore, String? clientName}) =>\n      registered('Marmot.newWithSecretStore', (ownerPort) => marmotNewWithSecretStore(rootPath: rootPath, secretStore: secretStore, clientName: clientName, ownerPort: ownerPort));"#,
        r#"static Future<Marmot> newInstance({required String rootPath}) =>\n      registered('Marmot.newInstance', (ownerPort) => marmotNew(rootPath: rootPath, ownerPort: ownerPort));"#,
    ] {
        assert!(attr.contains(want), "{want}\nnot in\n{attr}");
    }
    assert!(!o.contains("Prefer") && !o.contains(" open("), "{o}");
}

#[test]
fn marmot_constructor_named_owner_port_fails_generation() {
    let (mut s, rules) = fixture();
    s.constructors[0]
        .inputs
        .push(FnParamMetadata::simple("owner_port", Type::Int64));
    let e = format!(
        "{:#}",
        emit(&s, &rules, "v0.20.0", &Lists::default())
            .err()
            .unwrap()
    );
    assert!(e.contains("owner_port"), "{e}");
}

fn emitted(s: &Surface, rules: &BTreeMap<String, TypeRule>, file: &str) -> String {
    listed(s, rules, &Lists::default(), file)
}

fn listed(s: &Surface, rules: &BTreeMap<String, TypeRule>, lists: &Lists, file: &str) -> String {
    emit(s, rules, "v0.20.0", lists)
        .unwrap()
        .files
        .into_iter()
        .find(|(n, _)| *n == file)
        .unwrap()
        .1
}

fn function(name: &str, is_async: bool, inputs: Vec<FnParamMetadata>) -> uniffi_meta::FnMetadata {
    uniffi_meta::FnMetadata {
        module_path: M.into(),
        name: name.into(),
        is_async,
        inputs,
        return_type: Some(Type::UInt64),
        throws: None,
        checksum: None,
        docstring: None,
    }
}

#[test]
fn free_function_without_callback_is_sync() {
    let (mut s, rules) = fixture();
    s.functions
        .push(function("max_file_media_ciphertext_bytes", false, vec![]));
    let lists = Lists {
        sync_functions: &["max_file_media_ciphertext_bytes"],
        ..Default::default()
    };
    let f = listed(&s, &rules, &lists, "functions.rs");
    assert!(
        f.contains("#[frb(sync)]\npub fn max_file_media_ciphertext_bytes() -> u64"),
        "{f}"
    );
}

#[test]
fn free_function_with_callback_param_stays_async() {
    let (mut s, rules) = fixture();
    let cb = Type::Object {
        module_path: M.into(),
        name: "SecretStore".into(),
        imp: ObjectImpl::CallbackTrait,
    };
    s.functions.push(function(
        "with_store",
        false,
        vec![FnParamMetadata::simple("store", cb)],
    ));
    let f = emitted(&s, &rules, "functions.rs");
    assert!(
        f.contains("pub fn with_store(") && !f.contains("#[frb(sync)]"),
        "{f}"
    );
}

#[test]
fn no_arg_new_on_a_handle_is_sync_but_not_with_args() {
    let (mut s, mut rules) = fixture();
    rules.insert("MediaFileTransferControlFfi".into(), TypeRule::Opaque);
    let ctor = |owner: &str, name: &str, inputs: Vec<FnParamMetadata>| ConstructorMetadata {
        module_path: M.into(),
        self_name: owner.into(),
        name: name.into(),
        is_async: false,
        inputs,
        throws: None,
        checksum: None,
        docstring: None,
    };
    s.objects
        .push(object("MediaFileTransferControlFfi", ObjectImpl::Struct));
    s.constructors
        .push(ctor("MediaFileTransferControlFfi", "new", vec![]));
    s.constructors.push(ctor(
        "EventsSubscription",
        "new_with",
        vec![FnParamMetadata::simple("x", Type::String)],
    ));
    let lists = Lists {
        sync_constructors: &["MediaFileTransferControlFfi.new"],
        ..Default::default()
    };
    let o = listed(&s, &rules, &lists, "objects.rs");
    assert!(
        o.contains("#[frb(sync)]\n    pub fn new() -> MediaFileTransferControlFfi"),
        "{o}"
    );
    assert!(o.contains("\n    pub fn new_with(x: String)"), "{o}");
    // Subscription cancel() plus the one constructor.
    assert_eq!(o.matches("#[frb(sync)]").count(), 2, "{o}");
}

fn no_arg_new(owner: &str) -> ConstructorMetadata {
    ConstructorMetadata {
        module_path: M.into(),
        self_name: owner.into(),
        name: "new".into(),
        is_async: false,
        inputs: vec![],
        throws: None,
        checksum: None,
        docstring: None,
    }
}

/// The fixture plus a free function and a no-arg constructor that would both run sync.
fn with_sync_candidates() -> (Surface, BTreeMap<String, TypeRule>) {
    let (mut s, rules) = fixture();
    s.functions
        .push(function("read_the_database", false, vec![]));
    s.constructors.push(no_arg_new("EventsSubscription"));
    (s, rules)
}

fn emit_err(s: &Surface, rules: &BTreeMap<String, TypeRule>, lists: &Lists) -> String {
    format!("{:#}", emit(s, rules, "v0.20.0", lists).err().unwrap())
}

#[test]
fn unlisted_sync_candidate_fails_generation() {
    let (mut s, rules) = fixture();
    s.functions
        .push(function("read_the_database", false, vec![]));
    let e = emit_err(&s, &rules, &Lists::default());
    for want in [
        "read_the_database",
        "SYNC_FUNCTIONS",
        "ASYNC_FUNCTIONS",
        "tool/bridgegen/src/emit_objects.rs",
    ] {
        assert!(e.contains(want), "{want} not in {e}");
    }

    let (mut s, rules) = fixture();
    s.constructors.push(no_arg_new("EventsSubscription"));
    let e = emit_err(&s, &rules, &Lists::default());
    for want in [
        "EventsSubscription.new",
        "SYNC_CONSTRUCTORS",
        "ASYNC_CONSTRUCTORS",
        "tool/bridgegen/src/emit_objects.rs",
    ] {
        assert!(e.contains(want), "{want} not in {e}");
    }
}

#[test]
fn async_listed_candidate_is_emitted_async() {
    let (s, rules) = with_sync_candidates();
    let lists = Lists {
        async_functions: &["read_the_database"],
        async_constructors: &["EventsSubscription.new"],
        ..Default::default()
    };
    let f = listed(&s, &rules, &lists, "functions.rs");
    assert!(
        f.contains("\npub fn read_the_database() -> u64") && !f.contains("#[frb(sync)]"),
        "{f}"
    );
    let o = listed(&s, &rules, &lists, "objects.rs");
    assert!(
        o.contains("\n    pub fn new() -> EventsSubscription"),
        "{o}"
    );
    assert_eq!(o.matches("#[frb(sync)]").count(), 1, "only cancel(): {o}");
}

#[test]
fn stale_list_entry_fails_generation() {
    let (s, rules) = with_sync_candidates();
    let base = Lists {
        sync_functions: &["read_the_database"],
        sync_constructors: &["EventsSubscription.new"],
        ..Default::default()
    };
    for (list, gone, lists) in [
        (
            "SYNC_FUNCTIONS",
            "gone",
            Lists {
                sync_functions: &["read_the_database", "gone"],
                ..base
            },
        ),
        (
            "ASYNC_FUNCTIONS",
            "gone",
            Lists {
                async_functions: &["gone"],
                ..base
            },
        ),
        (
            "SYNC_CONSTRUCTORS",
            "Gone.new",
            Lists {
                sync_constructors: &["EventsSubscription.new", "Gone.new"],
                ..base
            },
        ),
        (
            "ASYNC_CONSTRUCTORS",
            "Gone.new",
            Lists {
                async_constructors: &["Gone.new"],
                ..base
            },
        ),
    ] {
        let e = emit_err(&s, &rules, &lists);
        assert!(
            e.contains(list) && e.contains(&format!("`{gone}`")),
            "{list}: {e}"
        );
    }
    // A function that now takes a callback is no longer a candidate.
    let (mut s, rules) = with_sync_candidates();
    s.functions[0].inputs.push(FnParamMetadata::simple(
        "store",
        Type::Object {
            module_path: M.into(),
            name: "SecretStore".into(),
            imp: ObjectImpl::CallbackTrait,
        },
    ));
    let e = emit_err(&s, &rules, &base);
    assert!(
        e.contains("read_the_database") && e.contains("SYNC_FUNCTIONS"),
        "{e}"
    );
}

#[test]
fn candidate_in_both_lists_fails_generation() {
    let (s, rules) = with_sync_candidates();
    let lists = Lists {
        sync_functions: &["read_the_database"],
        async_functions: &["read_the_database"],
        sync_constructors: &["EventsSubscription.new"],
        ..Default::default()
    };
    let e = emit_err(&s, &rules, &lists);
    assert!(e.contains("read_the_database") && e.contains("both"), "{e}");
}

#[test]
fn free_function_with_callback_inside_a_record_stays_async() {
    let (mut s, _) = fixture();
    s.records.push(RecordMetadata {
        module_path: M.into(),
        name: "Options".into(),
        remote: false,
        fields: vec![FieldMetadata {
            name: "secret_store".into(),
            ty: opt(Type::Object {
                module_path: M.into(),
                name: "SecretStore".into(),
                imp: ObjectImpl::CallbackTrait,
            }),
            default: None,
            docstring: None,
        }],
        docstring: None,
    });
    let options = Type::Record {
        module_path: M.into(),
        name: "Options".into(),
    };
    s.functions.push(function(
        "open_with",
        false,
        vec![FnParamMetadata::simple(
            "options",
            Type::Sequence {
                inner_type: Box::new(options),
            },
        )],
    ));
    let rules = classify(&s).unwrap();
    let f = emitted(&s, &rules, "functions.rs");
    assert!(
        f.contains("pub fn open_with(") && !f.contains("#[frb(sync)]"),
        "{f}"
    );
}

#[test]
fn async_callback_param_is_borrowed_and_cloned_before_the_executor() {
    let (mut s, rules) = fixture();
    let signer = Type::Object {
        module_path: M.into(),
        name: "ExternalAccountSignerFfi".into(),
        imp: ObjectImpl::CallbackTrait,
    };
    s.methods.push(method(
        "Marmot",
        "login_external_signer",
        true,
        vec![
            FnParamMetadata::simple("signer", signer.clone()),
            FnParamMetadata::simple("fallback", opt(signer)),
        ],
        None,
        None,
    ));
    let o = emitted(&s, &rules, "objects.rs");
    for want in [
        "pub async fn login_external_signer(&self, signer: &DartExternalAccountSigner, fallback: Option<RustAutoOpaque<DartExternalAccountSigner>>)",
        "let signer = Arc::new(signer.clone()) as Arc<dyn upstream::ExternalAccountSignerFfi>;",
        "let fallback = match fallback { Some(v) => Some(Arc::new(v.read().await.clone()) as Arc<dyn upstream::ExternalAccountSignerFfi>), None => None };",
    ] {
        assert!(o.contains(want), "{want}\nnot in\n{o}");
    }
}
