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

generate-bridge:
    flutter_rust_bridge_codegen generate

analyze:
    flutter analyze

check: check-pin build-rust analyze
