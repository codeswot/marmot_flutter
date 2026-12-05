#!/usr/bin/env bash
# Points both Package.swift files at MarmotFlutterRust.xcframework.zip of release
# precompiled_<crate hash>: rewrites the rustURL and rustChecksum lines.
#   tool/stamp_spm.sh [--check]
# --check changes nothing and exits 1 when the manifests are stamped for another crate hash or
# their checksum differs from the published zip. Needs gh and network.
set -euo pipefail
cd "$(dirname "$0")/.."
check=${1:-}
[ -z "$check" ] || [ "$check" = --check ] || { echo "stamp-spm: unknown argument $check (usage: tool/stamp_spm.sh [--check])" >&2; exit 1; }
repo=codeswot/marmot_flutter
manifests=(ios/marmot_flutter/Package.swift macos/marmot_flutter/Package.swift)

hash=$(tool/crate_hash.sh)
tag=precompiled_$hash
if [ -n "$check" ]; then
  for m in "${manifests[@]}"; do
    old=$(sed -n 's|^let rustURL = ".*/precompiled_\([0-9a-f]*\)/.*|\1|p' "$m")
    [ "$old" = "$hash" ] || { echo "stamp-spm: Package.swift stamped for ${old:-nothing}, sources are $hash ($m)" >&2; exit 1; }
  done
fi

tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
gh release download "$tag" -R "$repo" -p MarmotFlutterRust.xcframework.zip -D "$tmp" \
  || { echo "stamp-spm: no MarmotFlutterRust.xcframework.zip in $tag yet (has Precompile finished?)" >&2; exit 1; }
sum=$(shasum -a 256 "$tmp/MarmotFlutterRust.xcframework.zip" | cut -d' ' -f1)

for m in "${manifests[@]}"; do
  if [ -n "$check" ]; then
    grep -qx "let rustChecksum = \"$sum\"" "$m" || { echo "stamp-spm: checksum mismatch ($m)" >&2; exit 1; }
  else
    sed -e "s|^let rustURL = .*|let rustURL = \"https://github.com/$repo/releases/download/$tag/MarmotFlutterRust.xcframework.zip\"|" \
      -e "s|^let rustChecksum = .*|let rustChecksum = \"$sum\"|" "$m" > "$tmp/m" && cat "$tmp/m" > "$m"
  fi
done
[ -n "$check" ] && echo "stamp-spm: stamped for $tag" || echo "stamp-spm: stamped $tag ($sum)"
