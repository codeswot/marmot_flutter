# Platform setup

Flutter 3.47.8 or newer.

| Platform | Minimum | Needs |
| --- | --- | --- |
| Android | minSdk 26 | Android Gradle Plugin 9.0+ (the plugin uses AGP 9's built-in Kotlin), Gradle 9.1+, JDK 17 |
| iOS | 18.0 | Keychain, see [Apple keychain](#apple-keychain) |
| macOS | 15.0 | Keychain, see [Apple keychain](#apple-keychain) |
| Linux | glibc 2.35 (precompiled binaries) | A running Secret Service (gnome-keyring or KWallet) on D-Bus |
| Windows | | Experimental, see [Windows](#windows) |

## Android

The example builds with AGP 9.0.1, Gradle 9.1.0 and JDK 17. Not yet run on an API 26 device.

The plugin sets up the keyring context itself. If the Android context is missing, every `Marmot` constructor throws a `StateError` naming itself, for example `StateError('marmot_flutter: Android context not initialised for Marmot.newWithConfiguration; is the plugin registered?')`.

Debug builds compile only the ABIs Flutter asks for (`flutter run` asks for the device's). The x86 emulator ABIs are added only when Gradle runs without Flutter's target platform, for example `./gradlew assembleDebug`.

## iOS and macOS: Swift Package Manager or CocoaPods

Both work. With Swift Package Manager (Flutter's default) the plugin's Swift package pulls in a prebuilt `MarmotFlutterRust.xcframework` from the `precompiled_<hash>` release; Swift packages can't run cargo, so there is no source build in that mode. With CocoaPods the build downloads the precompiled binary or compiles from source (see [Building from source](building-from-source.md)). To build from source, switch your app to CocoaPods:

```yaml
flutter:
  disable-swift-package-manager: true
```

In a path or git checkout of this repo, `just xcframework` builds the xcframework from source instead (needs `ODIN`). It builds macOS arm64 and the arm64 simulator unless you name the Rust targets, for example `just xcframework aarch64-apple-ios` for an iPhone. A local `MarmotFlutterRust.xcframework` in `ios/marmot_flutter` or `macos/marmot_flutter` wins over the download.

## Apple keychain

The default secret store is the OS keychain. A sandboxed macOS debug app needs only the `network.client` / `network.server` entitlements. Signed or notarized release builds may also need `keychain-access-groups` (not tried yet). On iOS the default keychain has only been tried on an iOS 27.2 simulator.

The plugin links `Security` and `SystemConfiguration` and ships upstream's privacy manifest (see [Apple privacy manifest](diagnostics.md#apple-privacy-manifest)) as the plugin's resource bundle in both modes (`marmot_flutter_privacy` with CocoaPods, `marmot_flutter_marmot_flutter` with Swift Package Manager).

## Linux without a desktop session

On headless CI, run under `dbus-run-session` with an unlocked `gnome-keyring-daemon --components=secrets`, or pass your own secret store.

## Windows

Upstream builds no Windows bindings and plans none ([map-platforms.md](https://github.com/marmot-protocol/mdk/blob/v0.21.0/docs/marmot-architecture/review/map-platforms.md#L28), §1 and observation 3). On Windows, owner-only file permissions are a no-op and replacing an account file isn't atomic. Precompiled Windows binaries are still published. Keep the root under `%LOCALAPPDATA%` (see [Storage and backups](storage.md#windows)). Source builds need Strawberry Perl (see [Building from source](building-from-source.md)).
