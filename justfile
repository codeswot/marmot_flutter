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
    cargo run --quiet --manifest-path tool/bridgegen/Cargo.toml -- rust/target/debug/libmarmot_flutter.{{ if os() == "macos" { "dylib" } else { "so" } }} --surface api/surface.txt --rust-out rust/src/api/generated --dart-out lib/src/generated
    flutter_rust_bridge_codegen generate
    just build-rust

test-bridgegen: (build-rust "--features metadata-only")
    MARMOT_LIB={{justfile_directory()}}/rust/target/debug/libmarmot_flutter.{{ if os() == "macos" { "dylib" } else { "so" } }} cargo test --manifest-path tool/bridgegen/Cargo.toml

# Moves the pin to an upstream tag (re-copies everything from upstream, regenerates, tests). Needs ODIN and network.
bump TAG *ARGS:
    bash tool/bump.sh {{TAG}} {{ARGS}}

# Rust unit tests of the plugin crate (executor, runtime registry). Needs ODIN.
test-rust:
    cd rust && cargo test

analyze:
    flutter analyze

check: check-pin build-rust analyze

# dart format, then rustfmt and clippy over the hand-written Rust; the generated modules carry #[rustfmt::skip] and #[allow(clippy::all)]. Needs ODIN.
lint:
    dart format --output=none --set-exit-if-changed lib test example/lib example/integration_test
    cd rust && cargo fmt --check
    cd tool/bridgegen && cargo fmt --check
    cd tool/test-relay && cargo fmt --check
    cd rust && cargo clippy --locked --all-targets -- -D warnings
    cd tool/bridgegen && cargo clippy --locked --all-targets -- -D warnings
    cd tool/test-relay && cargo clippy --locked --all-targets -- -D warnings

# Runs CMD with MARMOT_TEST_RELAY set to a fresh local relay (tool/test-relay prints its URL, exits when stdin closes).
_with-relay CMD:
    #!/usr/bin/env bash
    set -eo pipefail
    cargo build --quiet --manifest-path tool/test-relay/Cargo.toml
    dir=$(mktemp -d); mkfifo "$dir/stdin"
    tool/test-relay/target/debug/test-relay < "$dir/stdin" > "$dir/out" &
    exec 3> "$dir/stdin"   # closing fd 3 (process exit) stops the relay
    trap 'kill $! 2>/dev/null; wait $! 2>/dev/null || true; rm -rf "$dir"' EXIT
    for _ in $(seq 100); do [ -s "$dir/out" ] && break; sleep 0.1; done
    MARMOT_TEST_RELAY=$(head -n1 "$dir/out")
    [ -n "$MARMOT_TEST_RELAY" ] || { echo "test relay printed no URL" >&2; exit 1; }
    export MARMOT_TEST_RELAY
    {{CMD}}

# Host-library tests against a local relay.
test: build-rust
    MARMOT_LIB="$PWD/rust/target/debug/libmarmot_flutter.{{ if os() == "macos" { "dylib" } else { "so" } }}" just _with-relay 'flutter test'

# macOS integration test: two accounts message each other through a local relay. Needs ODIN.
e2e:
    just _with-relay 'cd example && flutter test integration_test/messaging_test.dart -d macos --dart-define=MARMOT_TEST_RELAY="$MARMOT_TEST_RELAY"'

# macOS integration test: drives the example app's UI (two accounts in one process) against a local relay. Needs ODIN.
e2e-app:
    just _with-relay 'cd example && flutter test integration_test/app_test.dart -d macos --dart-define=MARMOT_TEST_RELAY="$MARMOT_TEST_RELAY" --dart-define=MARMOT_RELAY="$MARMOT_TEST_RELAY"'

# Platform integration test (open_test.dart) on DEVICE (a macOS, iOS-simulator or Android device id) against a local relay. Needs ODIN.
# An iOS simulator reaches the host's 127.0.0.1 directly; a physical Android device needs `adb reverse` first.
e2e-apple DEVICE='macos':
    just _with-relay 'cd example && flutter test integration_test/open_test.dart -d "{{DEVICE}}" --dart-define=MARMOT_TEST_RELAY="$MARMOT_TEST_RELAY"'

# Builds MarmotFlutterRust.xcframework (debug) for the Swift packages and copies it into ios/ and macos/marmot_flutter, where it wins over the stamped URL. Needs ODIN.
xcframework *TARGETS='aarch64-apple-darwin aarch64-apple-ios-sim':
    bash tool/xcframework.sh {{TARGETS}}

# Stamps both Package.swift files with the URL and checksum of the published xcframework for the current crate hash; --check only compares. Needs gh.
stamp-spm *ARGS:
    bash tool/stamp_spm.sh {{ARGS}}

_reference:
    #!/usr/bin/env bash
    set -eo pipefail
    tag=$(sed -n 's/^tag=//p' MARMOT_VERSION)
    mkdir -p rust/target
    curl -fsSL -o rust/target/API-REFERENCE.md "https://github.com/marmot-protocol/mdk/releases/download/marmotkit-$tag/API-REFERENCE.md"

_bridgegen *ARGS:
    cargo run --quiet --manifest-path tool/bridgegen/Cargo.toml -- rust/target/debug/libmarmot_flutter.{{ if os() == "macos" { "dylib" } else { "so" } }} --surface api/surface.txt --rust-out rust/src/api/generated --dart-out lib/src/generated --frb-dart lib/src/rust/api/generated --reference rust/target/API-REFERENCE.md --coverage COVERAGE.md {{ARGS}}

# Regenerates COVERAGE.md (counts, plus the comparison with upstream's API-REFERENCE.md for the pinned tag). Needs ODIN and network.
coverage: (build-rust "--features metadata-only") _reference (_bridgegen)

# CI guard: committed bridge output and COVERAGE.md match a fresh generation, frb output is current, export names match upstream's reference. Needs ODIN and network.
parity: (build-rust "--features metadata-only") _reference (_bridgegen "--check")
    #!/usr/bin/env bash
    set -eo pipefail
    flutter_rust_bridge_codegen generate
    # porcelain, not `git diff`: also catches untracked files frb newly writes
    # pubspec.lock files follow the local Flutter SDK's pinned packages, not generation
    dirty=$(git status --porcelain -- . ':(exclude)*pubspec.lock')
    if [ -n "$dirty" ]; then echo "tree differs after generation:" >&2; echo "$dirty" >&2; exit 1; fi
