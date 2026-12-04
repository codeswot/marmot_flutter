default:
    @just --list

# Needs ODIN=/path/to/odin (upstream's build step). An unused patch fails the build.
build-rust *ARGS:
    #!/usr/bin/env bash
    set -eo pipefail
    cd rust
    cargo build {{ARGS}} 2>&1 | tee ../.build-rust.log
    if grep -qi 'was not used in the crate graph' ../.build-rust.log; then echo "unused patch" >&2; exit 1; fi
    rm -f ../.build-rust.log

check-pin:
    bash tool/check_pin.sh

# Needs ODIN. bridgegen reads upstream's UniFFI metadata from a host build without the
# bridge (feature metadata-only; `pub use upstream;` keeps the UNIFFI_META_* symbols linked),
# so it still runs when the generated code no longer compiles. Then the normal build.
generate: (build-rust "--features metadata-only")
    cargo run --quiet --manifest-path tool/bridgegen/Cargo.toml -- rust/target/debug/libmarmot_dart.{{ if os() == "macos" { "dylib" } else { "so" } }} --surface api/surface.txt --rust-out rust/src/api/generated
    flutter_rust_bridge_codegen generate
    just build-rust

test-bridgegen: (build-rust "--features metadata-only")
    MARMOT_LIB={{justfile_directory()}}/rust/target/debug/libmarmot_dart.{{ if os() == "macos" { "dylib" } else { "so" } }} cargo test --manifest-path tool/bridgegen/Cargo.toml

analyze:
    flutter analyze

check: check-pin build-rust analyze
