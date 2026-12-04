#!/usr/bin/env bash
# Fails unless <so> exports the JNI symbol(s) Keyring.kt's `external` functions need.
set -eu
so=${1:?usage: check_android_symbols.sh <libmarmot_dart.so>}
nm=$(ls "${ANDROID_NDK_HOME:-${ANDROID_HOME:-$HOME/Library/Android/sdk}/ndk/$(ls "${ANDROID_HOME:-$HOME/Library/Android/sdk}/ndk" | tail -n1)}"/toolchains/llvm/prebuilt/*/bin/llvm-nm | head -n1)
want=Java_io_crates_keyring_Keyring_00024Companion_initializeNdkContext
if "$nm" -D --defined-only "$so" | grep -qw "$want"; then echo "PASS: $want exported"; else echo "FAIL: $want not exported by $so" >&2; exit 1; fi
