#!/usr/bin/env bash
# Prints cargokit's crate hash of rust/, the <hash> in release tag precompiled_<hash>.
# Same computation cargokit runs at build time (cargokit/build_tool/lib/src/crate_hash.dart).
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root/cargokit/build_tool"
dart pub get >/dev/null
# the entry point has to live inside the build_tool package to import it
tool=bin/crate_hash_tool.dart
trap 'rm -f "$tool"' EXIT
cat > "$tool" <<'DART'
import 'package:build_tool/src/crate_hash.dart';
void main(List<String> a) => print(CrateHash.compute(a.first));
DART
hash=$(dart run "$tool" "$root/rust")
[[ $hash =~ ^[0-9a-f]{32}$ ]] || { echo "crate_hash: bad hash: $hash" >&2; exit 1; }
echo "$hash"
