use anyhow::{bail, Context, Result};
use bridgegen::{classify::classify, emit_dart, emit_objects, emit_types, load::load, surface::render};
use camino::Utf8PathBuf;

const MARMOT_VERSION: &str = include_str!("../../../MARMOT_VERSION");

/// Writes `text` to `path`, or with `check` fails if the file differs.
fn put(path: &str, text: &str, check: bool) -> Result<()> {
    if check {
        if std::fs::read_to_string(path).unwrap_or_default() != text {
            bail!("{path} is out of date; run `just generate`");
        }
        return Ok(());
    }
    std::fs::write(path, text).with_context(|| format!("writing {path}"))
}

fn main() -> Result<()> {
    let (mut lib, mut surface, mut rust_out, mut dart_out, mut check) = (None, None, None, None, false);
    let mut args = std::env::args().skip(1);
    while let Some(a) = args.next() {
        match a.as_str() {
            "--surface" => surface = Some(args.next().context("--surface needs a path")?),
            "--rust-out" => rust_out = Some(args.next().context("--rust-out needs a directory")?),
            "--check" => check = true,
            "--dart-out" => dart_out = Some(args.next().context("--dart-out needs a directory")?),
            _ if a.starts_with("--") => bail!("unknown flag {a}"),
            _ if lib.is_none() => lib = Some(Utf8PathBuf::from(a)),
            _ => bail!("unexpected argument {a}"),
        }
    }
    let lib = lib.context("usage: bridgegen <library> [--surface FILE] [--rust-out DIR] [--dart-out DIR] [--check]")?;
    let tag = MARMOT_VERSION.lines().find_map(|l| l.strip_prefix("tag=")).context("MARMOT_VERSION has no tag=")?;
    let s = load(&lib)?;
    let rules = classify(&s)?;
    let mut emitted = emit_types::emit(&s, &rules, tag)?;
    let objects = emit_objects::emit(&s, &rules, tag)?;
    emitted.files.extend(objects.files);
    emitted.defaults_not_carried.extend(objects.defaults_not_carried);
    emitted.dart_renamed.extend(objects.dart_renamed);
    if let Some(dir) = rust_out {
        if !check {
            std::fs::create_dir_all(&dir)?;
        }
        for (name, text) in &emitted.files {
            put(&format!("{dir}/{name}"), text, check)?;
        }
    }
    if let Some(dir) = dart_out {
        if !check {
            std::fs::create_dir_all(&dir)?;
        }
        put(&format!("{dir}/watch.g.dart"), &emit_dart::emit(&s, tag)?, check)?;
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
        put(&p, &text, check)?;
    }
    Ok(())
}
