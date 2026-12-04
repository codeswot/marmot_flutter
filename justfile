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
    cargo run --quiet --manifest-path tool/bridgegen/Cargo.toml -- rust/target/debug/libmarmot_dart.{{ if os() == "macos" { "dylib" } else { "so" } }} --surface api/surface.txt --rust-out rust/src/api/generated --dart-out lib/src/generated
    flutter_rust_bridge_codegen generate
    just build-rust

test-bridgegen: (build-rust "--features metadata-only")
    MARMOT_LIB={{justfile_directory()}}/rust/target/debug/libmarmot_dart.{{ if os() == "macos" { "dylib" } else { "so" } }} cargo test --manifest-path tool/bridgegen/Cargo.toml

analyze:
    flutter analyze

check: check-pin build-rust analyze

# Host-library tests against a local relay (tool/test-relay prints its URL, exits when stdin closes).
test: build-rust
    #!/usr/bin/env bash
    set -eo pipefail
    cargo build --quiet --manifest-path tool/test-relay/Cargo.toml
    dir=$(mktemp -d); mkfifo "$dir/stdin"
    tool/test-relay/target/debug/test-relay < "$dir/stdin" > "$dir/out" &
    exec 3> "$dir/stdin"   # closing fd 3 (process exit) stops the relay
    trap 'kill $! 2>/dev/null || true; rm -rf "$dir"' EXIT
    for _ in $(seq 100); do [ -s "$dir/out" ] && break; sleep 0.1; done
    URL=$(head -n1 "$dir/out")
    MARMOT_LIB="$PWD/rust/target/debug/libmarmot_dart.{{ if os() == "macos" { "dylib" } else { "so" } }}" MARMOT_TEST_RELAY="$URL" flutter test
