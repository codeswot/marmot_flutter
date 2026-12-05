#!/usr/bin/env bash
# Moves the pin to an upstream marmot-protocol/mdk tag. Everything copied from upstream is copied
# again from upstream's own files at that tag.
#   tool/bump.sh <tag> [--pin-only]
# --pin-only stops after rewriting the pin files (CI then installs the new Rust and Odin from
# MARMOT_VERSION and runs the full script again, which finds the pin files already current).
# Needs network, git, just, ODIN (for generate/test), flutter_rust_bridge_codegen@2.13.0 and cargo-about 0.9.3.
# Optional env: BUMP_LOG (append command output), BUMP_SUMMARY (write the markdown summary there).
set -euo pipefail
cd "$(dirname "$0")/.."
tag=${1:?usage: tool/bump.sh <tag> [--pin-only]}
pin_only=${2:-}
[ -z "$pin_only" ] || [ "$pin_only" = --pin-only ] || { echo "bump: unknown argument $pin_only (usage: tool/bump.sh <tag> [--pin-only])" >&2; exit 1; }
die() { echo "bump: $*" >&2; exit 1; }

results=()
summary() {
  local rc=$?
  {
    echo "### Results for $tag"
    # ${arr[@]+...}: an empty array is an unbound variable under set -u on bash 3.2
    for r in ${results[@]+"${results[@]}"}; do echo "- $r"; done
    echo
    echo "### api/surface.txt"
    if [ -n "$(git status --porcelain api/surface.txt)" ]; then
      echo "added: $(git diff -U0 api/surface.txt | grep -c '^+[^+]' || true), removed: $(git diff -U0 api/surface.txt | grep -c '^-[^-]' || true)"
      echo '```diff'; git diff -U0 api/surface.txt | grep '^[+-][^+-]' | head -n 200; echo '```'
    else
      echo "unchanged"
    fi
  } | tee -a "${BUMP_SUMMARY:-/dev/null}"
  rm -rf "${tmp:-}"
  exit $rc
}
failed=0
step() { # step <name> <cmd...>: run and record; later steps still run (failure is reported at the end)
  local name=$1 rc; shift; echo "== $name"
  set +e; "$@" 2>&1 | tee -a "${BUMP_LOG:-/dev/null}"; rc=${PIPESTATUS[0]}; set -e
  if [ "$rc" = 0 ]; then results+=("pass: $name"); else results+=("FAIL: $name"); failed=1; fi
}
tmp=$(mktemp -d); trap summary EXIT

git clone -q -c advice.detachedHead=false --depth 1 --branch "$tag" https://github.com/marmot-protocol/mdk "$tmp/up" || die "cannot clone tag $tag"
up=$tmp/up
commit=$(git -C "$up" rev-parse HEAD)
need() { [ -f "$up/$1" ] || die "upstream $tag has no $1"; }
for f in Cargo.toml Cargo.lock rust-toolchain.toml crates/marmot-markdown/build.rs crates/marmot-markdown/README.md \
  crates/marmot-uniffi/kotlin-support/io/crates/keyring/Keyring.kt crates/marmot-uniffi/apple-privacy/PrivacyInfo.xcprivacy; do need "$f"; done

# Toolchain and Odin
rust=$(sed -n 's/^channel = "\(.*\)"/\1/p' "$up/rust-toolchain.toml")
[ -n "$rust" ] || die "no channel in upstream rust-toolchain.toml"
short=$(sed -n 's/^const ODIN_REVISION: &str = "\([0-9a-f]*\)";/\1/p' "$up/crates/marmot-markdown/build.rs")
read -r odin odin_commit < <(sed -n 's/.*Odin `\([^`]*\)` at commit `\([0-9a-f]\{40\}\)`.*/\1 \2/p' "$up/crates/marmot-markdown/README.md" | head -n1)
[ -n "$short" ] && [ -n "${odin:-}" ] || die "cannot read Odin pin from marmot-markdown build.rs / README.md"
case $odin_commit in "$short"*) ;; *) die "Odin commit $odin_commit (README) does not match ODIN_REVISION $short (build.rs)";; esac

printf 'tag=%s\ncommit=%s\nodin=%s\nodin-commit=%s\nrust=%s\n' "$tag" "$commit" "$odin" "$odin_commit" "$rust" > MARMOT_VERSION
sed "s/^channel = .*/channel = \"$rust\"/" rust/rust-toolchain.toml > "$tmp/t" && mv "$tmp/t" rust/rust-toolchain.toml

# rust/Cargo.toml: tag, and the [patch.crates-io] entries
grep -q '^upstream = .*tag = "' rust/Cargo.toml || die "no upstream tag line in rust/Cargo.toml"
sed "/^upstream = /s/tag = \"[^\"]*\"/tag = \"$tag\"/" rust/Cargo.toml > "$tmp/c"
awk '/^\[patch.crates-io\]/{f=1;next} /^\[/{f=0} f&&/^[a-z0-9_-]+ *=/' "$up/Cargo.toml" > "$tmp/patch"
[ -s "$tmp/patch" ] || die "upstream $tag has no [patch.crates-io] entries"
grep -q '}[[:space:]]*$' "$tmp/patch" && ! grep -vq '}[[:space:]]*$' "$tmp/patch" || die "upstream [patch.crates-io] has an entry that is not a single-line inline table: $(cat "$tmp/patch")"
awk -v pf="$tmp/patch" '/^\[patch.crates-io\]/{print; while((getline l < pf)>0) print l; f=1; next} /^\[/{f=0} f&&/^[a-z0-9_-]+ *=/{next} {print}' "$tmp/c" > rust/Cargo.toml

# Cargo.lock: upstream's, then cargo adds our crate and drops what only upstream's other crates use
cp "$up/Cargo.lock" rust/Cargo.lock

# bridgegen reads upstream's UniFFI metadata with its own uniffi_* crates: the hand pin must follow upstream's lock
up_uniffi=$(awk '$0=="name = \"uniffi\""{f=1;next} f&&/^version = /{gsub(/"/,"",$3);print $3;exit}' "$up/Cargo.lock")
[ -n "$up_uniffi" ] || die "no uniffi entry in upstream Cargo.lock"
for c in uniffi_bindgen uniffi_meta; do
  [ "$(sed -n "s/^$c = \"=\([^\"]*\)\".*/\1/p" tool/bridgegen/Cargo.toml)" = "$up_uniffi" ] || die "tool/bridgegen/Cargo.toml $c is not pinned to upstream's uniffi $up_uniffi (update the =pins and Cargo.lock by hand)"
done

# Files copied from upstream
kt=android/src/main/kotlin/io/crates/keyring/Keyring.kt
src=$up/crates/marmot-uniffi/kotlin-support/io/crates/keyring/Keyring.kt
[ "$(grep -cF 'System.loadLibrary("marmot_uniffi")' "$src")" = 1 ] || die 'Keyring.kt: System.loadLibrary("marmot_uniffi") not found exactly once'
{
  echo '// Copied from marmot-uniffi kotlin-support at the pinned tag (see MARMOT_VERSION), with'
  echo '// System.loadLibrary("marmot_uniffi") changed to "marmot_flutter". tool/bump.sh re-copies it.'
  sed 's/System.loadLibrary("marmot_uniffi")/System.loadLibrary("marmot_flutter")/' "$src"
} > $kt
# Privacy manifests: rendered by upstream's own script with product analytics on (matches the features in rust/Cargo.toml)
priv=$up/crates/marmot-uniffi
[ -f "$priv/apple-privacy.py" ] || die "upstream $tag has no crates/marmot-uniffi/apple-privacy.py"
[ -d "$priv/apple-privacy" ] || die "upstream $tag has no crates/marmot-uniffi/apple-privacy/"
for p in ios macos; do python3 -I "$priv/apple-privacy.py" $p/marmot_flutter/Sources/marmot_flutter/PrivacyInfo.xcprivacy --privacy-dir "$priv/apple-privacy" --product-analytics 1 || die "apple-privacy.py failed for $p"; done

# Build profiles: workspace profiles do not apply to a dependency, so rust/Cargo.toml copies them.
# Warn when an upstream setting is missing from ours (ours may add settings, e.g. strip = "none").
prof() { awk '/^\[/{s=$0} /^\[profile/{p=1} /^\[/&&!/^\[profile/{p=0} p&&/^[a-z-]+ *=/{gsub(/ +/," "); print s, $0}' "$1" | sort; }
missing=$(comm -23 <(prof "$up/Cargo.toml") <(prof rust/Cargo.toml))
[ -z "$missing" ] || { echo "bump: WARNING upstream [profile] settings absent from rust/Cargo.toml (review by hand):" >&2; echo "$missing" >&2; }

(cd rust && cargo metadata --format-version 1 >/dev/null)
echo "pin files rewritten for $tag ($commit)"
[ "$pin_only" = --pin-only ] && { results+=("pin files rewritten"); exit 0; }

step "check-pin" just check-pin
step "generate" just generate
# after generate: the build has settled rust/Cargo.lock
step "licences" cargo about generate --manifest-path rust/Cargo.toml -c tool/about/about.toml tool/about/about.hbs -o THIRD_PARTY_LICENSES.md
step "coverage" just coverage
step "test-bridgegen" just test-bridgegen
step "test" just test
exit $failed
