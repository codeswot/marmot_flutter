# Contributing

## Setup

- Rust 1.97.1 with `llvm-tools-preview` (`rust/rust-toolchain.toml` selects the version).
- Odin `dev-2026-10`, passed as `ODIN=/path/to/odin`. Nothing looks for it on `PATH`.
- [`just`](https://github.com/casey/just).
- `flutter_rust_bridge_codegen` 2.13.0 (`cargo install flutter_rust_bridge_codegen --version 2.13.0 --locked`), for `just generate` and `just parity`.
- At least 8 GB of RAM to compile `marmot-uniffi`.

## Before a PR

```sh
export ODIN=/path/to/odin
just check    # pin check, Rust build, flutter analyze
just lint     # dart format, rustfmt, clippy
just test     # host tests against a local relay
just parity   # generated code matches a fresh generation (needs network)
```

## Generated files

Never edit them by hand: `lib/src/rust/**`, `lib/src/generated/**`, `rust/src/api/generated/**`, `rust/src/frb_generated.rs`, `api/surface.txt`, `COVERAGE.md`, `THIRD_PARTY_LICENSES.md`. [MAINTAINING.md](MAINTAINING.md) lists what is generated, copied from upstream or hand-written, and the commands that regenerate each.

## Vendored cargokit

`cargokit/` carries local changes. Each is marked `marmot_flutter:` in the code and listed in MAINTAINING.md "Vendored cargokit"; mark and list any new one the same way.

## Commits

[Conventional Commits](https://www.conventionalcommits.org/) (`feat:`, `fix:`, `docs:`, `ci:`, `chore:`, ...), one concern per commit. No attribution or co-author lines.
