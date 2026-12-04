default:
    @just --list

# Needs ODIN=/path/to/odin (upstream's build step). An unused patch fails the build.
build-rust:
    #!/usr/bin/env bash
    set -eo pipefail
    cd rust
    cargo build 2>&1 | tee ../.build-rust.log
    if grep -qi 'was not used in the crate graph' ../.build-rust.log; then echo "unused patch" >&2; exit 1; fi
    rm -f ../.build-rust.log

check-pin:
    bash tool/check_pin.sh

# Needs ODIN. bridgegen reads upstream's UniFFI metadata from the host build
# (rust/src/lib.rs `pub use upstream;` keeps the UNIFFI_META_* symbols linked).
generate: build-rust
    cargo run --quiet --manifest-path tool/bridgegen/Cargo.toml -- rust/target/debug/libmarmot_dart.{{ if os() == "macos" { "dylib" } else { "so" } }} --surface api/surface.txt --rust-out rust/src/api/generated
    flutter_rust_bridge_codegen generate

test-bridgegen: build-rust
    MARMOT_LIB={{justfile_directory()}}/rust/target/debug/libmarmot_dart.{{ if os() == "macos" { "dylib" } else { "so" } }} cargo test --manifest-path tool/bridgegen/Cargo.toml

analyze:
    flutter analyze

check: check-pin build-rust analyze
