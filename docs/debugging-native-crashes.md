# Debugging native crashes

The precompiled Android and Linux libraries are stripped. Their symbols are in the same `precompiled_<hash>` release, as `<target>_libmarmot_flutter.so.debug` (for example `aarch64-linux-android_libmarmot_flutter.so.debug`). The hash is in the build log line "Computed crate hash", and is the name of the `precompiled/<hash>` directory under your app's `build/`.

- **Android:** rename the file to `libmarmot_flutter.so` in an empty directory and run `ndk-stack -sym <dir>` on the tombstone or logcat crash. For Play Console (not tried yet), zip it as `<abi>/libmarmot_flutter.so` and upload it as the release's native debug symbols. The ABI for each target: `aarch64-linux-android` → `arm64-v8a`, `armv7-linux-androideabi` → `armeabi-v7a`, `i686-linux-android` → `x86`, `x86_64-linux-android` → `x86_64`.
- **Linux:** rename it to `libmarmot_flutter.so.debug` and put it next to `libmarmot_flutter.so` (or in gdb's `debug-file-directory`); gdb finds it from there. For a single address: `addr2line -f -C -e libmarmot_flutter.so.debug <offset>`.

Each `.debug` file has the same build-id as its library. For symbols without a download, build from source with `use_precompiled_binaries: false` in `cargokit_options.yaml` (see [Building from source](building-from-source.md)). Apple `.a` files aren't stripped. The Swift Package Manager xcframework's dylibs are stripped of local symbols (`strip -x`).
