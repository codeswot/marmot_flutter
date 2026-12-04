# Precompiled binary sizes

Hand-maintained. Update this file after each precompile run that publishes a new `precompiled_<hash>` release.

Current: marmot-uniffi `v0.20.0` with features `otlp-export`, `product-analytics-export` and `app-performance-telemetry`. Release `precompiled_25661e4d8fcbc9ec4a0d4f46f68b821a`, built 2026-12-04 with Rust 1.97.1.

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

Sizes are of the downloaded artifacts, in decimal MB, from the GitHub release assets. A build downloads only the artifacts for its own targets.

These artifacts are not stripped. The release profile copies upstream's `strip = "none"`, and upstream's own MarmotKit assets are the same: `marmotkit-android-0.20.0.zip` is 112 MB.

What ships inside an app is smaller:
- Apple: the `.a` files are static libraries. The linker keeps only the code the app uses, and Xcode strips the app for release.
- Android: the Android Gradle plugin strips `.so` files when it packages the APK or AAB.
- Linux and Windows: Flutter bundles the library as it is, so the app grows by the size above.

To refresh the table:

```sh
gh release view precompiled_<hash> -R codeswot/marmot_flutter --json assets --jq '.assets[] | "\(.size)\t\(.name)"'
```
