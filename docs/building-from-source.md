# Building from source

The Rust library comes as a signed precompiled binary whenever one is published for the package's sources. The binaries are GitHub releases `precompiled_<hash>` of this repo. Downloads are gzip-compressed and checked against the public key in `rust/cargokit.yaml` before use. [BINARY-SIZES.md](../BINARY-SIZES.md) lists their sizes.

The build compiles from source only when no binary matches the sources and target, or when your app opts out with a `cargokit_options.yaml` next to its `pubspec.yaml`:

```yaml
use_precompiled_binaries: false
```

A build that fails with "Odin is required; install dev-2026-10 or set ODIN" fell back to source.

On iOS and macOS with Swift Package Manager there is no source build; see [Platform setup](platform-setup.md#ios-and-macos-swift-package-manager-or-cocoapods).

## Prerequisites

- Rust 1.97.1 with the `llvm-tools-preview` component (`rustup component add llvm-tools-preview --toolchain 1.97.1`). `rust/rust-toolchain.toml` selects the version and rustup installs it on first build. Upstream's markdown build step uses its `llvm-nm`, `llvm-objcopy` and `llvm-ar`.
- The Odin compiler `dev-2026-10`, with `ODIN=/path/to/odin` set in the build environment. Upstream's markdown build step needs it.
- At least 8 GB of RAM while compiling `marmot-uniffi`.
- Windows: Strawberry Perl, with `OPENSSL_SRC_PERL` pointing at it (for example `C:\Strawberry\perl\bin\perl.exe`). OpenSSL is built from source and needs a Perl that handles long paths.
