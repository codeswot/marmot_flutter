#!/usr/bin/env bash
# Publish gate: `flutter pub publish --dry-run` passes with no warning but the exact-pin one on
# flutter_rust_bridge, the archive holds none of the paths below, and the SPM stamp is current.
#   tool/publish_check.sh [--no-stamp]
# --no-stamp skips `tool/stamp_spm.sh --check` (CI: the stamp only matches once main's Precompile
# run has published the xcframework for the current crate hash).
set -euo pipefail
cd "$(dirname "$0")/.."
export LC_ALL=C

out=$(mktemp); trap 'rm -f "$out"' EXIT
rc=0; flutter pub publish --dry-run > "$out" 2>&1 || rc=$?
fail=0

# Archive paths from pub's file tree: each level indents 4 columns ("│   " or "    "), dirs carry no size.
files=$(sed 's/│   /    /g' "$out" | awk '
  match($0, /^ *(├|└)── /) {
    d = (RLENGTH - 10) / 4; name = substr($0, RLENGTH + 1)
    if (name ~ / \([^)]*\)$/) sub(/ \([^)]*\)$/, "", name); else name = name "/"
    p[d] = name; path = ""; for (i = 0; i <= d; i++) path = path p[i]
    print path
  }')
[ -n "$files" ] || { cat "$out"; echo "publish_check: no file list in the dry-run output" >&2; exit 1; }
stray=$(grep -E '^(tool/|android/app/|linux/flutter/|example/android/build/|\.superpowers/|docs/)|MarmotFlutterRust\.xcframework' <<<"$files" || true)
if [ -n "$stray" ]; then echo "publish_check: the archive holds:" >&2; echo "$stray" >&2; fail=1; fi

# Exit 65 means warnings; the exact flutter_rust_bridge pin (the Rust crate must match) is the only one allowed.
warnings=$(sed -n '/^Validating package/,$p' "$out" | grep '^\* ' || true)
other=$(grep -v '^\* Your dependency on "flutter_rust_bridge" should allow more than one version' <<<"$warnings" || true)
if [ "$rc" != 0 ] && { [ "$rc" != 65 ] || [ -n "$other" ]; }; then
  sed -n '/^Validating package/,$p' "$out" >&2
  echo "publish_check: dry run exited $rc" >&2; fail=1
fi

if [ "${1:-}" != --no-stamp ]; then bash tool/stamp_spm.sh --check || fail=1; fi

[ "$fail" = 0 ] && echo "publish_check: ok ($(grep -c . <<<"$files") archive entries)"
exit $fail
