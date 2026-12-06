# Precompiled binary sizes

Updated by hand after each precompile run that publishes a new `precompiled_<hash>` release.

Current: marmot-uniffi `v0.20.0` with features `otlp-export`, `product-analytics-export` and `app-performance-telemetry`. Release `precompiled_e83567ffafaa914daf0257d1b894e3b2`, built 2026-12-05 with Rust 1.97.1.

| Target | Artifact | Download (MB) | Unpacked (MB) |
|---|---|---:|---:|
| aarch64-apple-ios | `libmarmot_flutter.a` | 46.7 | 153.8 |
| aarch64-apple-ios-sim | `libmarmot_flutter.a` | 45.7 | 151.7 |
| x86_64-apple-ios | `libmarmot_flutter.a` | 44.0 | 151.0 |
| aarch64-apple-darwin | `libmarmot_flutter.a` | 46.5 | 152.6 |
| x86_64-apple-darwin | `libmarmot_flutter.a` | 44.9 | 154.5 |
| aarch64-linux-android | `libmarmot_flutter.so` | 35.7 | 84.4 |
| armv7-linux-androideabi | `libmarmot_flutter.so` | 32.7 | 60.9 |
| i686-linux-android | `libmarmot_flutter.so` | 38.7 | 97.5 |
| x86_64-linux-android | `libmarmot_flutter.so` | 37.4 | 96.3 |
| x86_64-unknown-linux-gnu | `libmarmot_flutter.so` | 38.2 | 98.1 |
| aarch64-unknown-linux-gnu | `libmarmot_flutter.so` | 37.0 | 87.1 |
| x86_64-pc-windows-msvc | `marmot_flutter.dll` | 44.3 | 129.3 |
| all Apple platforms | `MarmotFlutterRust.xcframework.zip` | 171.2 | |

Sizes are in decimal MB. Download is the release asset `<target>_<library>.gz`; a build downloads it and unpacks it to the library, and only for its own targets. The Swift Package Manager build downloads the xcframework zip instead (Xcode unpacks it).

Android and Linux artifacts are stripped, with their symbols split into `<target>_libmarmot_flutter.so.debug` assets of the same release (see [Debugging native crashes](docs/debugging-native-crashes.md)). Upstream strips its Android libraries too (`kotlin-bindings.sh:292`); its 112 MB `marmotkit-android-0.20.0.zip` holds 4 ABIs, zip-compressed. Apple `.a` files stay unstripped: the app's linker and Xcode strip them. The Swift Package Manager xcframework's dylibs are stripped of local symbols (`strip -x`); the exported `frbgen_*` stay. The Windows DLL has no debug info in it (the PDB is a separate file). The release profile keeps `strip = "none"`; stripping happens after the build, so the symbols can be kept.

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
