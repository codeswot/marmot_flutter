# Precompiled binary sizes

Updated by hand after each precompile run that publishes a new `precompiled_<hash>` release.

Current: marmot-uniffi `v0.20.0` with features `otlp-export`, `product-analytics-export` and `app-performance-telemetry`. Release `precompiled_25661e4d8fcbc9ec4a0d4f46f68b821a`, built 2026-12-04 with Rust 1.97.1, before Android and Linux were stripped.

| Target | Artifact | Size (MB) |
|---|---|---:|
| aarch64-apple-ios | `libmarmot_flutter.a` | 153.9 |
| aarch64-apple-ios-sim | `libmarmot_flutter.a` | 151.8 |
| x86_64-apple-ios | `libmarmot_flutter.a` | 151.0 |
| aarch64-apple-darwin | `libmarmot_flutter.a` | 152.7 |
| x86_64-apple-darwin | `libmarmot_flutter.a` | 154.5 |
| aarch64-linux-android | `libmarmot_flutter.so` | 119.4 |
| armv7-linux-androideabi | `libmarmot_flutter.so` | 96.9 |
| i686-linux-android | `libmarmot_flutter.so` | 125.0 |
| x86_64-linux-android | `libmarmot_flutter.so` | 125.5 |
| x86_64-unknown-linux-gnu | `libmarmot_flutter.so` | 129.0 |
| aarch64-unknown-linux-gnu | `libmarmot_flutter.so` | 121.7 |
| x86_64-pc-windows-msvc | `marmot_flutter.dll` | 129.2 |

Sizes are of the release assets, in decimal MB. This release predates compression; newer releases publish `<target>_<library>.gz`, so a build downloads the `.gz` and unpacks it to the library. A build downloads only the artifacts for its own targets.

Android and Linux artifacts are stripped, with their symbols split into `<target>_libmarmot_flutter.so.debug` assets of the same release (see README "Debugging native crashes"). Upstream strips its Android libraries too (`kotlin-bindings.sh:292`); its 112 MB `marmotkit-android-0.20.0.zip` holds 4 ABIs, zip-compressed. Apple `.a` files stay unstripped: the app's linker and Xcode strip them. The Swift Package Manager xcframework's dylibs are stripped of local symbols (`strip -x`); the exported `frbgen_*` stay. The Windows DLL has no debug info in it (the PDB is a separate file). The release profile keeps `strip = "none"`; stripping happens after the build, so the symbols can be kept.

What ships inside an app is smaller:
- Apple: the `.a` files are static libraries. The linker keeps only the code the app uses, and Xcode strips the app for release.
- Android: the Android Gradle plugin strips `.so` files when it packages the APK or AAB.
- Linux and Windows: Flutter bundles the library as it is, so the app grows by the size above.

To refresh the table:

```sh
gh release view precompiled_<hash> -R codeswot/marmot_flutter --json assets --jq '.assets[] | "\(.size)\t\(.name)"'
```
