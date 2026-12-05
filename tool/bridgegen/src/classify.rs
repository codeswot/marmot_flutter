use crate::load::Surface;
use anyhow::{bail, Result};
use std::collections::{BTreeMap, BTreeSet};
use uniffi_meta::{FieldMetadata, Type};

/// How a named upstream type crosses the bridge.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum TypeRule {
    /// `pub use` plus `#[frb(mirror)]`: frb converts the upstream type directly.
    Mirror,
    /// Our own copy of the type with `From` conversions to and from upstream.
    Owned,
    /// `#[frb(opaque)]` handle around `Arc<upstream X>`.
    Opaque,
    /// Upstream callback trait, implemented by a hand-written Dart adapter.
    Callback,
}

/// The callback traits the hand-written adapters in `rust/src/api/callbacks.rs` implement.
pub const CALLBACK_TRAITS: [&str; 2] = ["ExternalAccountSignerFfi", "SecretStore"];

pub fn upstream_path(module_path: &str, name: &str) -> String {
    for m in ["conversions", "subscriptions"] {
        if module_path.starts_with(&format!("marmot_uniffi::{m}")) {
            return format!("upstream::{m}::{name}");
        }
    }
    format!("upstream::{name}")
}

/// Calls `f` on `t` and every type nested in it.
pub fn walk<'a>(t: &'a Type, f: &mut impl FnMut(&'a Type)) {
    f(t);
    match t {
        Type::Optional { inner_type } | Type::Sequence { inner_type } => walk(inner_type, f),
        Type::Map {
            key_type,
            value_type,
        } => {
            walk(key_type, f);
            walk(value_type, f);
        }
        _ => {}
    }
}

/// Name of the record, enum or object a (possibly wrapped) type refers to.
pub fn named(t: &Type) -> Option<&str> {
    match t {
        Type::Record { name, .. } | Type::Enum { name, .. } | Type::Object { name, .. } => {
            Some(name)
        }
        _ => None,
    }
}

/// Every field of every record and enum variant, with the type it belongs to.
pub fn all_fields(s: &Surface) -> impl Iterator<Item = (&str, &FieldMetadata)> {
    let r = s
        .records
        .iter()
        .flat_map(|r| r.fields.iter().map(move |f| (r.name.as_str(), f)));
    let e = s.enums.iter().flat_map(|e| {
        e.variants
            .iter()
            .flat_map(move |v| v.fields.iter().map(move |f| (e.name.as_str(), f)))
    });
    r.chain(e)
}

pub fn classify(s: &Surface) -> Result<BTreeMap<String, TypeRule>> {
    if let Some(c) = s.custom_types.first() {
        bail!(
            "unsupported custom type `{}`: no bridge rule for uniffi custom types",
            c.name
        );
    }
    for e in &s.enums {
        for v in &e.variants {
            if v.fields.iter().any(|f| f.name.is_empty()) {
                bail!(
                    "unsupported tuple variant `{}::{}`: frb mirror/owned rules need named fields",
                    e.name,
                    v.name
                );
            }
        }
    }
    for (owner, f) in all_fields(s) {
        let mut bad = None;
        walk(&f.ty, &mut |t| {
            if let Type::Map { key_type, .. } = t {
                if **key_type != Type::String {
                    bad = Some(());
                }
            }
        });
        if bad.is_some() {
            bail!(
                "unsupported map key in `{owner}.{}`: only String keys are bridged",
                f.name
            );
        }
    }
    let found: BTreeSet<&str> = s.callback_traits.iter().map(|c| c.name.as_str()).collect();
    let expected: BTreeSet<&str> = CALLBACK_TRAITS.into_iter().collect();
    if found != expected {
        bail!(
            "callback traits changed: unexpected {:?}, missing {:?}; callbacks.rs has adapters only for {:?}",
            found.difference(&expected).collect::<Vec<_>>(),
            expected.difference(&found).collect::<Vec<_>>(),
            CALLBACK_TRAITS
        );
    }

    let mut rules = BTreeMap::new();
    for o in &s.objects {
        rules.insert(o.name.clone(), TypeRule::Opaque);
    }
    for c in &s.callback_traits {
        rules.insert(c.name.clone(), TypeRule::Callback);
    }
    for r in &s.records {
        rules.insert(r.name.clone(), TypeRule::Mirror);
    }
    for e in &s.enums {
        let has_fields = e.variants.iter().any(|v| !v.fields.is_empty());
        rules.insert(
            e.name.clone(),
            if has_fields {
                TypeRule::Owned
            } else {
                TypeRule::Mirror
            },
        );
    }
    // Least fixed point: a type with a field that is (through Option/Sequence/Map) not Mirror-able is Owned.
    loop {
        let mut changed = false;
        for (owner, f) in all_fields(s) {
            if rules[owner] == TypeRule::Owned {
                continue;
            }
            let mut owned = false;
            walk(&f.ty, &mut |t| {
                if let Some(n) = named(t) {
                    owned |= matches!(
                        rules.get(n),
                        Some(TypeRule::Owned | TypeRule::Opaque | TypeRule::Callback)
                    );
                }
            });
            if owned {
                rules.insert(owner.to_string(), TypeRule::Owned);
                changed = true;
            }
        }
        if !changed {
            return Ok(rules);
        }
    }
}
