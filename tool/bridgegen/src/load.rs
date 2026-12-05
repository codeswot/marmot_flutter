use anyhow::{bail, Result};
use camino::Utf8Path;
use uniffi_bindgen::macro_metadata::extract_from_library;
use uniffi_meta::{
    ConstructorMetadata, CustomTypeMetadata, EnumMetadata, FnMetadata, Metadata, MethodMetadata,
    ObjectImpl, ObjectMetadata, RecordMetadata, TraitMethodMetadata,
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
    // Kept, not dropped: `classify` stops with an error on any custom type.
    pub custom_types: Vec<CustomTypeMetadata>,
}

pub fn load(library: &Utf8Path) -> Result<Surface> {
    route(extract_from_library(library)?)
}

pub fn route(items: Vec<Metadata>) -> Result<Surface> {
    let mut s = Surface::default();
    for item in items {
        if !item.module_path().starts_with("marmot_uniffi") {
            continue;
        }
        // Exhaustive: a new Metadata variant in a uniffi bump breaks the build here.
        match item {
            Metadata::Namespace(n) => {
                if n.crate_name != "marmot_uniffi" {
                    bail!("unsupported metadata: Namespace crate `{}` (expected marmot_uniffi)", n.crate_name);
                }
            }
            Metadata::UdlFile(u) => bail!(
                "unsupported metadata variant UdlFile `{}`: upstream is proc-macro only; its export mechanism changed",
                u.file_stub
            ),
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
            // Named error rather than an unstable Debug rendering: v0.20.0 has none; add a rule when one appears.
            Metadata::UniffiTrait(t) => bail!("unsupported metadata variant UniffiTrait: {t:?}"),
            Metadata::ObjectTraitImpl(t) => {
                bail!("unsupported metadata variant ObjectTraitImpl: {} for {:?}", t.trait_name, t.ty)
            }
        }
    }
    s.objects.sort_by(|a, b| a.name.cmp(&b.name));
    s.callback_traits.sort_by(|a, b| a.name.cmp(&b.name));
    s.methods
        .sort_by(|a, b| (&a.self_name, &a.name).cmp(&(&b.self_name, &b.name)));
    s.constructors
        .sort_by(|a, b| (&a.self_name, &a.name).cmp(&(&b.self_name, &b.name)));
    s.functions.sort_by(|a, b| a.name.cmp(&b.name));
    s.records.sort_by(|a, b| a.name.cmp(&b.name));
    s.enums.sort_by(|a, b| a.name.cmp(&b.name));
    s.trait_methods
        .sort_by(|a, b| (&a.trait_name, a.index).cmp(&(&b.trait_name, b.index)));
    s.custom_types.sort_by(|a, b| a.name.cmp(&b.name));
    Ok(s)
}
