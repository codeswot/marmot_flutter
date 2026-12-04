use anyhow::{bail, Context, Result};
use bridgegen::{load::load, surface::render};
use camino::Utf8PathBuf;

fn main() -> Result<()> {
    let (mut lib, mut surface, mut check) = (None, None, false);
    let mut args = std::env::args().skip(1);
    while let Some(a) = args.next() {
        match a.as_str() {
            "--surface" => surface = Some(args.next().context("--surface needs a path")?),
            "--check" => check = true,
            "--rust-out" | "--dart-out" => bail!("{a} not implemented yet"),
            _ if a.starts_with("--") => bail!("unknown flag {a}"),
            _ if lib.is_none() => lib = Some(Utf8PathBuf::from(a)),
            _ => bail!("unexpected argument {a}"),
        }
    }
    let lib = lib.context("usage: bridgegen <library> [--surface FILE] [--rust-out DIR] [--dart-out DIR] [--check]")?;
    let text = render(&load(&lib)?);
    if let Some(p) = surface {
        if check {
            if std::fs::read_to_string(&p).unwrap_or_default() != text {
                bail!("{p} is out of date; run `just generate`");
            }
        } else {
            std::fs::write(&p, text).with_context(|| format!("writing {p}"))?;
        }
    }
    Ok(())
}
