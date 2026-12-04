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
# [patch.crates-io] entries are read from rust/Cargo.toml (tool/bump.sh copies them from upstream)
patch() { sed -n "s/^$1 = .*$2 = \"\([^\"]*\)\".*/\1/p" rust/Cargo.toml; }
hax_src="git+$(patch hax-lib-macros git)?rev=$(patch hax-lib-macros rev)#"
sqlite_src="git+$(patch libsqlite3-sys git)?rev=$(patch libsqlite3-sys rev)#"
# hax-lib-macros 0.4.2 (registry) legitimately coexists; the patch targets 0.3.7
all_pinned hax-lib-macros 0.3.7 "$hax_src" || fail "hax-lib-macros 0.3.7 not (only) pinned to the [patch.crates-io] git rev"
all_pinned libsqlite3-sys "" "$sqlite_src" || fail "libsqlite3-sys not (only) pinned to the [patch.crates-io] git rev"
! grep -q 'patch.unused' "${LOCK:-rust/Cargo.lock}" 2>/dev/null || fail "Cargo.lock has [[patch.unused]]: a patch is unused"
grep -q "^channel = \"$rust\"" rust/rust-toolchain.toml 2>/dev/null || fail "toolchain channel != $rust"
[ $rc = 0 ] && echo "check-pin: ok"
exit $rc
