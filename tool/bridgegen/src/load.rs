use anyhow::{bail, Result};
use camino::Utf8Path;
use uniffi_bindgen::macro_metadata::extract_from_library;
use uniffi_meta::{
    ConstructorMetadata, CustomTypeMetadata, EnumMetadata, FnMetadata,
    MethodMetadata, Metadata, ObjectImpl, ObjectMetadata, ObjectTraitImplMetadata, RecordMetadata,
    TraitMethodMetadata, UniffiTraitMetadata,
};

/// Everything upstream (`marmot_uniffi*` module paths) exports, sorted by name.
#[derive(Default)]
pub struct Surface {
    pub objects: Vec<ObjectMetadata>,
    pub callback_traits: Vec<ObjectMetadata>,
    pub methods: Vec<MethodMetadata>,
    pub constructors: Vec<ConstructorMetadata>,
    pub functions: Vec<FnMetadata>,
    pub records: Vec<RecordMetadata>,
    pub enums: Vec<EnumMetadata>,
    pub trait_methods: Vec<TraitMethodMetadata>,
    // Stored, not dropped: later tasks decide (Task 3 errors on custom types).
    pub custom_types: Vec<CustomTypeMetadata>,
    pub uniffi_traits: Vec<UniffiTraitMetadata>,
    pub object_trait_impls: Vec<ObjectTraitImplMetadata>,
}

pub fn load(library: &Utf8Path) -> Result<Surface> {
    let mut s = Surface::default();
    for item in extract_from_library(library)? {
        if !item.module_path().starts_with("marmot_uniffi") {
            continue;
        }
        // Exhaustive on purpose: a new Metadata variant in a uniffi bump breaks the build here.
        match item {
            // Macro-only crate: namespace/UDL markers carry no API.
            Metadata::Namespace(_) | Metadata::UdlFile(_) => {}
            Metadata::Func(f) => s.functions.push(f),
            Metadata::Object(o) => match o.imp {
                ObjectImpl::Struct => s.objects.push(o),
                ObjectImpl::CallbackTrait => s.callback_traits.push(o),
                ObjectImpl::Trait => bail!("unsupported metadata: Object `{}` with imp Trait", o.name),
            },
            Metadata::CallbackInterface(c) => {
                bail!("unsupported metadata variant CallbackInterface `{}`", c.name)
            }
            Metadata::Record(r) => s.records.push(r),
            Metadata::Enum(e) => s.enums.push(e),
            Metadata::Constructor(c) => s.constructors.push(c),
            Metadata::Method(m) => s.methods.push(m),
            Metadata::TraitMethod(m) => s.trait_methods.push(m),
            Metadata::CustomType(c) => s.custom_types.push(c),
            Metadata::UniffiTrait(t) => s.uniffi_traits.push(t),
            Metadata::ObjectTraitImpl(t) => s.object_trait_impls.push(t),
        }
    }
    s.objects.sort_by(|a, b| a.name.cmp(&b.name));
    s.callback_traits.sort_by(|a, b| a.name.cmp(&b.name));
    s.methods.sort_by(|a, b| (&a.self_name, &a.name).cmp(&(&b.self_name, &b.name)));
    s.constructors.sort_by(|a, b| (&a.self_name, &a.name).cmp(&(&b.self_name, &b.name)));
    s.functions.sort_by(|a, b| a.name.cmp(&b.name));
    s.records.sort_by(|a, b| a.name.cmp(&b.name));
    s.enums.sort_by(|a, b| a.name.cmp(&b.name));
    s.trait_methods.sort_by(|a, b| (&a.trait_name, a.index).cmp(&(&b.trait_name, b.index)));
    s.custom_types.sort_by(|a, b| a.name.cmp(&b.name));
    Ok(s)
}
