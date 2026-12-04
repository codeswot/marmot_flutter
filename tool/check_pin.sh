#!/usr/bin/env bash
# Fails unless the crate, lockfile and toolchain match MARMOT_VERSION.
set -u
cd "$(dirname "$0")/.."
get() { sed -n "s/^$1=//p" MARMOT_VERSION; }
tag=$(get tag); rust=$(get rust); rc=0
fail() { echo "check-pin: $1" >&2; rc=1; }
grep -q "tag = \"$tag\"" rust/Cargo.toml 2>/dev/null || fail "rust/Cargo.toml tag != $tag"
# every source line of every lock entry named $1
lock_srcs() { awk -v n="$1" '$0=="name = \"" n "\""{f=1;next} f&&/^source = /{print;f=0} /^\[\[package\]\]/{f=0}' rust/Cargo.lock 2>/dev/null; }
lock_srcs hax-lib-macros | grep -q '^source = "git+https://github.com/cryspen/hax.git?rev=8f9cb576e58f6cc7e9ed249a7d4439b0f7ed0da7#' || fail "hax-lib-macros not pinned git"
lock_srcs libsqlite3-sys | grep -qx 'source = "git+https://github.com/rusqlite/rusqlite.git?rev=5ae7fdf83085c595fd54f977b3a56ccacabaf16b#5ae7fdf83085c595fd54f977b3a56ccacabaf16b"' || fail "libsqlite3-sys not pinned git"
grep -q "^channel = \"$rust\"" rust/rust-toolchain.toml 2>/dev/null || fail "toolchain channel != $rust"
[ $rc = 0 ] && echo "check-pin: ok"
exit $rc
