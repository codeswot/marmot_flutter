#!/usr/bin/env bash
# Fails unless the crate, lockfile and toolchain match MARMOT_VERSION.
set -u
cd "$(dirname "$0")/.."
get() { sed -n "s/^$1=//p" MARMOT_VERSION; }
tag=$(get tag); rust=$(get rust); rc=0
fail() { echo "check-pin: $1" >&2; rc=1; }
grep -q "tag = \"$tag\"" rust/Cargo.toml 2>/dev/null || fail "rust/Cargo.toml tag != $tag"
# "version source" of every lock entry named $1 (source "-" if none)
lock_entries() { awk -v n="$1" '$0=="name = \"" n "\""{f=1;v="";next} f&&/^version = /{v=$3;gsub(/"/,"",v)} f&&/^source = /{print v, substr($0,11,length($0)-11);f=0} /^\[\[package\]\]/{f=0}' "${LOCK:-rust/Cargo.lock}" 2>/dev/null; }
# every entry of $1 (restricted to version $2 when given) must have source $3; at least one must exist
all_pinned() {
  local out; out=$(lock_entries "$1" | awk -v v="${2:-}" 'v==""||$1==v')
  [ -n "$out" ] && ! printf '%s\n' "$out" | awk -v s="$3" 'index($2,s)!=1{bad=1} END{exit !bad}'
}
# hax-lib-macros 0.4.2 (registry) legitimately coexists; the patch targets 0.3.7
all_pinned hax-lib-macros 0.3.7 'git+https://github.com/cryspen/hax.git?rev=8f9cb576e58f6cc7e9ed249a7d4439b0f7ed0da7#' || fail "hax-lib-macros 0.3.7 not (only) pinned git"
all_pinned libsqlite3-sys "" 'git+https://github.com/rusqlite/rusqlite.git?rev=5ae7fdf83085c595fd54f977b3a56ccacabaf16b#' || fail "libsqlite3-sys not (only) pinned git"
! grep -q 'patch.unused' "${LOCK:-rust/Cargo.lock}" 2>/dev/null || fail "Cargo.lock has [[patch.unused]]: a patch is unused"
grep -q "^channel = \"$rust\"" rust/rust-toolchain.toml 2>/dev/null || fail "toolchain channel != $rust"
[ $rc = 0 ] && echo "check-pin: ok"
exit $rc
