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
# hax-lib-macros 0.4.2 (registry) legitimately coexists; the patched version is whichever lock entry has the git source
hax_v=$(lock_entries hax-lib-macros | awk -v s="$hax_src" 'index($2,s)==1{print $1; exit}')
{ [ -n "$hax_v" ] && all_pinned hax-lib-macros "$hax_v" "$hax_src"; } || fail "no hax-lib-macros lock entry from the [patch.crates-io] git rev (patch unused?)"
all_pinned libsqlite3-sys "" "$sqlite_src" || fail "libsqlite3-sys not (only) pinned to the [patch.crates-io] git rev"
# one ndk-context instance: rust/Cargo.toml's must be the one upstream's keyring uses
[ "$(grep -c '^name = "ndk-context"$' "${LOCK:-rust/Cargo.lock}" 2>/dev/null)" -le 1 ] || fail "ndk-context: more than one version in Cargo.lock (ours must be the same instance upstream's keyring uses)"
# bridgegen's hand-pinned uniffi_* must equal the uniffi in the lock
lock_uniffi=$(lock_entries uniffi | awk '{print $1; exit}')
for c in uniffi_bindgen uniffi_meta; do
  [ "$(sed -n "s/^$c = \"=\([^\"]*\)\".*/\1/p" tool/bridgegen/Cargo.toml)" = "$lock_uniffi" ] || fail "tool/bridgegen/Cargo.toml $c pin != uniffi $lock_uniffi in Cargo.lock"
done
! grep -q 'patch.unused' "${LOCK:-rust/Cargo.lock}" 2>/dev/null || fail "Cargo.lock has [[patch.unused]]: a patch is unused"
grep -q "^channel = \"$rust\"" rust/rust-toolchain.toml 2>/dev/null || fail "toolchain channel != $rust"
[ $rc = 0 ] && echo "check-pin: ok"
exit $rc
