#!/usr/bin/env bash
# Fails unless <so> exports the JNI symbol of every `external fun` in Keyring.kt (default: the
# plugin's copy), so a bump that changes upstream's shim cannot drift unnoticed.
set -eu
so=${1:?usage: check_android_symbols.sh <libmarmot_flutter.so> [Keyring.kt]}
so=$(cd "$(dirname "$so")" && pwd)/$(basename "$so")  # before the cd below
cd "$(dirname "$0")/.."
kt=${2:-android/src/main/kotlin/io/crates/keyring/Keyring.kt}
sdk=${ANDROID_HOME:-${ANDROID_SDK_ROOT:-$HOME/Library/Android/sdk}}
ndk=${ANDROID_NDK_HOME:-$sdk/ndk/$(ls "$sdk/ndk" 2>/dev/null | sort -V | tail -n1)}
nm=$(ls "$ndk"/toolchains/llvm/prebuilt/*/bin/llvm-nm 2>/dev/null | head -n1 || true)
[ -n "$nm" ] || { echo "FAIL: llvm-nm not found under NDK '$ndk' (set ANDROID_NDK_HOME)" >&2; exit 1; }
[ -f "$kt" ] || { echo "FAIL: $kt not found" >&2; exit 1; }
funs=$(sed -n 's/.*external[[:space:]][[:space:]]*fun[[:space:]][[:space:]]*\([A-Za-z0-9_]*\).*/\1/p' "$kt")
[ -n "$funs" ] || { echo "FAIL: no 'external fun' found in $kt" >&2; exit 1; }
# Mangling below assumes the functions live in `companion object` of class io.crates.keyring.Keyring.
grep -q 'companion object' "$kt" || { echo "FAIL: $kt has no companion object; update this script's JNI mangling" >&2; exit 1; }
syms=$("$nm" -D --defined-only "$so")
rc=0
for f in $funs; do
  want=Java_io_crates_keyring_Keyring_00024Companion_$f
  if printf '%s\n' "$syms" | grep -qw "$want"; then echo "PASS: $want"; else echo "FAIL: $want not exported by $so" >&2; rc=1; fi
done
exit $rc
