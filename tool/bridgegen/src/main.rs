use anyhow::{bail, Context, Result};
use bridgegen::{classify::classify, coverage, emit_dart, emit_objects, emit_types, load::load, surface::render};
use camino::Utf8PathBuf;

const MARMOT_VERSION: &str = include_str!("../../../MARMOT_VERSION");

/// Writes `text` to `path`; with `check`, records the path in `stale` if the file differs.
fn put(path: &str, text: &str, check: bool, stale: &mut Vec<String>) -> Result<()> {
    if check {
        if std::fs::read_to_string(path).unwrap_or_default() != text {
            stale.push(path.into());
        }
        return Ok(());
    }
    std::fs::write(path, text).with_context(|| format!("writing {path}"))
}

fn main() -> Result<()> {
    let (mut lib, mut surface, mut rust_out, mut dart_out, mut check) = (None, None, None, None, false);
    let (mut reference, mut coverage_out, mut frb_dart) = (None, None, None);
    let mut stale = Vec::new();
    let mut args = std::env::args().skip(1);
    while let Some(a) = args.next() {
        match a.as_str() {
            "--surface" => surface = Some(args.next().context("--surface needs a path")?),
            "--rust-out" => rust_out = Some(args.next().context("--rust-out needs a directory")?),
            "--reference" => reference = Some(args.next().context("--reference needs API-REFERENCE.md")?),
            "--coverage" => coverage_out = Some(args.next().context("--coverage needs a path")?),
            "--frb-dart" => frb_dart = Some(args.next().context("--frb-dart needs a directory")?),
            "--check" => check = true,
            "--dart-out" => dart_out = Some(args.next().context("--dart-out needs a directory")?),
            _ if a.starts_with("--") => bail!("unknown flag {a}"),
            _ if lib.is_none() => lib = Some(Utf8PathBuf::from(a)),
            _ => bail!("unexpected argument {a}"),
        }
    }
    let lib = lib.context("usage: bridgegen <library> [--surface FILE] [--rust-out DIR] [--dart-out DIR] [--check] [--reference FILE --coverage FILE --frb-dart DIR]")?;
    let tag = MARMOT_VERSION.lines().find_map(|l| l.strip_prefix("tag=")).context("MARMOT_VERSION has no tag=")?;
    let s = load(&lib)?;
    let rules = classify(&s)?;
    let mut emitted = emit_types::emit(&s, &rules, tag)?;
    let objects = emit_objects::emit(&s, &rules, tag)?;
    emitted.files.extend(objects.files);
    emitted.defaults_not_carried.extend(objects.defaults_not_carried);
    emitted.dart_renamed.extend(objects.dart_renamed);
    if let Some(dir) = &rust_out {
        if !check {
            std::fs::create_dir_all(&dir)?;
        }
        for (name, text) in &emitted.files {
            put(&format!("{dir}/{name}"), text, check, &mut stale)?;
        }
    }
    if let Some(dir) = &dart_out {
        if !check {
            std::fs::create_dir_all(&dir)?;
        }
        put(&format!("{dir}/watch.g.dart"), &emit_dart::emit(&s, tag)?, check, &mut stale)?;
    }
    if let Some(p) = surface {
        let mut text = render(&s);
        for (title, items) in [("defaults-not-carried", &emitted.defaults_not_carried), ("dart-renamed", &emitted.dart_renamed)] {
            if !items.is_empty() {
                text.push_str(&format!("{title}\n"));
                for d in items {
                    text.push_str(&format!("  {d}\n"));
                }
            }
        }
        put(&p, &text, check, &mut stale)?;
    }
    let mut mismatch = None;
    if let Some(out) = coverage_out {
        let md = std::fs::read_to_string(reference.context("--coverage needs --reference")?)?;
        let frb = frb_dart.context("--coverage needs --frb-dart")?;
        let mut dart = Vec::new();
        for dir in [frb.as_str(), dart_out.as_deref().context("--coverage needs --dart-out")?] {
            let mut files: Vec<_> = std::fs::read_dir(dir)?.collect::<Result<_, _>>()?;
            files.sort_by_key(|f| f.file_name());
            for f in files {
                let name = f.file_name().to_string_lossy().into_owned();
                if name.ends_with(".dart") && !name.ends_with(".freezed.dart") {
                    dart.push((name, coverage::count_dart_symbols(&std::fs::read_to_string(f.path())?)));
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
        put(&out, &coverage::report(tag, &s, &rules, &dart, &comparison), check, &mut stale)?;
    }
    if !stale.is_empty() {
        bail!("out of date; run `just generate` (and `just coverage`): {}", stale.join(", "));
    }
    if let Some(e) = mismatch {
        return Err(e);
    }
    Ok(())
}
