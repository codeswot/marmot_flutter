use anyhow::{bail, Context, Result};
use bridgegen::{
    classify::classify, coverage, emit_dart, emit_objects, emit_types, load::load, surface::render,
};
use camino::Utf8PathBuf;

const MARMOT_VERSION: &str = include_str!("../../../MARMOT_VERSION");

/// Output sink: writes files, or with `check` records files that differ. `wanted` collects every path
/// emitted; `Path` compares by component, so `dir//a.rs` (from `--rust-out dir/`) equals `dir/a.rs`.
#[derive(Default)]
struct Out {
    check: bool,
    stale: Vec<String>,
    wanted: std::collections::BTreeSet<std::path::PathBuf>,
}

impl Out {
    fn put(&mut self, path: &str, text: &str) -> Result<()> {
        self.wanted.insert(path.into());
        if self.check {
            if std::fs::read_to_string(path).unwrap_or_default() != text {
                self.stale.push(path.into());
            }
            return Ok(());
        }
        std::fs::write(path, text).with_context(|| format!("writing {path}"))
    }

    /// `dir` is owned by bridgegen: files in it that were not emitted are orphans (removed, or with `check` reported).
    fn sweep(&mut self, dir: &str) -> Result<()> {
        if !std::path::Path::new(dir).exists() {
            return Ok(());
        }
        for f in std::fs::read_dir(dir)? {
            let path = f?.path();
            if !self.wanted.contains(&path) {
                if self.check {
                    self.stale.push(format!("{} (orphan)", path.display()));
                } else {
                    std::fs::remove_file(&path)?;
                }
            }
        }
        Ok(())
    }
}

fn main() -> Result<()> {
    let (mut lib, mut surface, mut rust_out, mut dart_out) = (None, None, None, None);
    let (mut reference, mut coverage_out, mut frb_dart) = (None, None, None);
    let mut out = Out::default();
    let mut args = std::env::args().skip(1);
    while let Some(a) = args.next() {
        match a.as_str() {
            "--surface" => surface = Some(args.next().context("--surface needs a path")?),
            "--rust-out" => rust_out = Some(args.next().context("--rust-out needs a directory")?),
            "--reference" => {
                reference = Some(args.next().context("--reference needs API-REFERENCE.md")?)
            }
            "--coverage" => coverage_out = Some(args.next().context("--coverage needs a path")?),
            "--frb-dart" => frb_dart = Some(args.next().context("--frb-dart needs a directory")?),
            "--check" => out.check = true,
            "--dart-out" => dart_out = Some(args.next().context("--dart-out needs a directory")?),
            _ if a.starts_with("--") => bail!("unknown flag {a}"),
            _ if lib.is_none() => lib = Some(Utf8PathBuf::from(a)),
            _ => bail!("unexpected argument {a}"),
        }
    }
    let lib = lib.context("usage: bridgegen <library> [--surface FILE] [--rust-out DIR] [--dart-out DIR] [--check] [--reference FILE --coverage FILE --frb-dart DIR]")?;
    let tag = MARMOT_VERSION
        .lines()
        .find_map(|l| l.strip_prefix("tag="))
        .context("MARMOT_VERSION has no tag=")?;
    let s = load(&lib)?;
    let rules = classify(&s)?;
    let mut emitted = emit_types::emit(&s, &rules, tag)?;
    let objects = emit_objects::emit(&s, &rules, tag, &emit_objects::LISTS)?;
    emitted.files.extend(objects.files);
    emitted
        .defaults_not_carried
        .extend(objects.defaults_not_carried);
    emitted.dart_renamed.extend(objects.dart_renamed);
    if let Some(dir) = &rust_out {
        if !out.check {
            std::fs::create_dir_all(dir)?;
        }
        for (name, text) in &emitted.files {
            out.put(&format!("{dir}/{name}"), text)?;
        }
        out.sweep(dir)?;
    }
    if let Some(dir) = &dart_out {
        if !out.check {
            std::fs::create_dir_all(dir)?;
        }
        out.put(&format!("{dir}/watch.g.dart"), &emit_dart::emit(&s, tag)?)?;
        out.sweep(dir)?;
    }
    if let Some(p) = surface {
        let mut text = render(&s);
        for (title, items) in [
            ("defaults-not-carried", &emitted.defaults_not_carried),
            ("dart-renamed", &emitted.dart_renamed),
        ] {
            if !items.is_empty() {
                text.push_str(&format!("{title}\n"));
                for d in items {
                    text.push_str(&format!("  {d}\n"));
                }
            }
        }
        out.put(&p, &text)?;
    }
    let mut mismatch = None;
    if let Some(cov) = coverage_out {
        let md = std::fs::read_to_string(reference.context("--coverage needs --reference")?)?;
        let frb = frb_dart.context("--coverage needs --frb-dart")?;
        let mut dart = Vec::new();
        for dir in [
            frb.as_str(),
            dart_out.as_deref().context("--coverage needs --dart-out")?,
        ] {
            let mut files: Vec<_> = std::fs::read_dir(dir)?.collect::<Result<_, _>>()?;
            files.sort_by_key(|f| f.file_name());
            for f in files {
                let name = f.file_name().to_string_lossy().into_owned();
                if name.ends_with(".dart") && !name.ends_with(".freezed.dart") {
                    dart.push((
                        name,
                        coverage::count_dart_symbols(&std::fs::read_to_string(f.path())?),
                    ));
                }
            }
        }
        let comparison = match coverage::compare(&md, &s) {
            Ok(()) => format!("Matches: all {} export names under \"Methods by source module\" are in Surface, and vice versa.", coverage::count_reference(&md)),
            Err(e) => {
                mismatch = Some(e);
                "MISMATCH: see bridgegen output.".to_string()
            }
        };
        out.put(&cov, &coverage::report(tag, &s, &rules, &dart, &comparison))?;
    }
    if !out.stale.is_empty() {
        bail!(
            "out of date; run `just generate` (and `just coverage`): {}",
            out.stale.join(", ")
        );
    }
    if let Some(e) = mismatch {
        return Err(e);
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::Out;

    #[test]
    fn sweep_keeps_emitted_files_when_dir_has_trailing_slash() -> anyhow::Result<()> {
        let dir = std::env::temp_dir().join(format!("bridgegen-sweep-{}", std::process::id()));
        std::fs::create_dir_all(&dir)?;
        let d = format!("{}/", dir.display());
        let mut out = Out::default();
        out.put(&format!("{d}/a.rs"), "x")?;
        out.sweep(&d)?;
        let kept = dir.join("a.rs").exists();
        std::fs::remove_dir_all(&dir)?;
        assert!(kept, "sweep removed a file it just wrote");
        Ok(())
    }
}
