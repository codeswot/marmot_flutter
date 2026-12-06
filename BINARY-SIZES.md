# Precompiled binary sizes

Updated by hand after each precompile run that publishes a new `precompiled_<hash>` release.

Current: marmot-uniffi `v0.21.0` with features `otlp-export`, `product-analytics-export` and `app-performance-telemetry`. Release `precompiled_303a75f317dcf7302c710fadb2eec37f`, built 2026-12-06 with Rust 1.97.1.

| Target | Artifact | Download (MB) | Unpacked (MB) |
|---|---|---:|---:|
| aarch64-apple-ios | `libmarmot_flutter.a` | 47.1 | 155.2 |
| aarch64-apple-ios-sim | `libmarmot_flutter.a` | 46.2 | 153.2 |
| x86_64-apple-ios | `libmarmot_flutter.a` | 44.5 | 152.5 |
| aarch64-apple-darwin | `libmarmot_flutter.a` | 47.0 | 154.0 |
| x86_64-apple-darwin | `libmarmot_flutter.a` | 45.3 | 156.0 |
| aarch64-linux-android | `libmarmot_flutter.so` | 36.0 | 85.3 |
| armv7-linux-androideabi | `libmarmot_flutter.so` | 33.0 | 61.3 |
| i686-linux-android | `libmarmot_flutter.so` | 39.2 | 98.6 |
| x86_64-linux-android | `libmarmot_flutter.so` | 37.8 | 97.4 |
| x86_64-unknown-linux-gnu | `libmarmot_flutter.so` | 38.6 | 99.2 |
| aarch64-unknown-linux-gnu | `libmarmot_flutter.so` | 37.4 | 88.0 |
| x86_64-pc-windows-msvc | `marmot_flutter.dll` | 44.8 | 130.3 |
| all Apple platforms | `MarmotFlutterRust.xcframework.zip` | 173.0 | |

Sizes are in decimal MB. Download is the release asset `<target>_<library>.gz`; a build downloads it and unpacks it to the library, and only for its own targets. The Swift Package Manager build downloads the xcframework zip instead (Xcode unpacks it).

Android and Linux artifacts are stripped, with their symbols split into `<target>_libmarmot_flutter.so.debug` assets of the same release (see [Debugging native crashes](docs/debugging-native-crashes.md)). Upstream strips its Android libraries too (`kotlin-bindings.sh:284`); its 113 MB `marmotkit-android-0.21.0.zip` holds 4 ABIs, zip-compressed. Apple `.a` files stay unstripped: the app's linker and Xcode strip them. The Swift Package Manager xcframework's dylibs are stripped of local symbols (`strip -x`); the exported `frbgen_*` stay. The Windows DLL has no debug info in it (the PDB is a separate file). The release profile keeps `strip = "none"`; stripping happens after the build, so the symbols can be kept.

What ships inside an app is smaller:
- Apple: the `.a` files are static libraries. The linker keeps only the code the app uses, and Xcode strips the app for release.
- Android: the Android Gradle plugin strips `.so` files when it packages the APK or AAB.
- Linux and Windows: Flutter bundles the library as it is, so the app grows by the unpacked size above.

To refresh the table:

```sh
gh release view precompiled_<hash> -R codeswot/marmot_flutter --json assets --jq '.assets[] | "\(.size)\t\(.name)"'
# unpacked sizes
gh release download precompiled_<hash> -R codeswot/marmot_flutter -p '*.gz' -D sizes && gzip -l sizes/*.gz
```
