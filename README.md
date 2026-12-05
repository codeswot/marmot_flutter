# marmot_flutter

End-to-end encrypted group messaging for Flutter, built on the [Marmot protocol](https://github.com/marmot-protocol/marmot) (MLS over Nostr). It wraps upstream's `marmot-uniffi` crate through `flutter_rust_bridge`, so the Dart API is upstream's API.

A pure-Dart `marmot_dart` core for CLIs and backends is planned, no date yet.

Pinned upstream: `marmot-uniffi` `v0.20.0` (see `MARMOT_VERSION`). Upgrading from 0.0.x? Read [MIGRATION.md](MIGRATION.md).

- Dart names are upstream's names in lowerCamelCase, the spelling Kotlin and Swift use. Types keep upstream's names (`AccountSummaryFfi`, `MarmotKitError`, ...).
- Upstream's reference for the pinned tag is the release asset `API-REFERENCE.md` of tag `marmotkit-v0.20.0`: <https://github.com/marmot-protocol/mdk/releases/download/marmotkit-v0.20.0/API-REFERENCE.md>. The guide that says which API to pick is [API-GUIDE.md](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/API-GUIDE.md). For another pin, replace `v0.20.0` with the tag in `MARMOT_VERSION`.
- [COVERAGE.md](COVERAGE.md) lists what's exposed.

## Install

```yaml
dependencies:
  marmot_flutter: ^1.0.0
```

or `flutter pub add marmot_flutter`.

The Rust library comes as a signed precompiled binary whenever one is published for the package's sources. The binaries are GitHub releases `precompiled_<hash>` of this repo. Downloads are gzip-compressed and checked against the public key in `rust/cargokit.yaml` before use.

The build compiles from source only when no binary matches the sources and target, or when your app opts out with a `cargokit_options.yaml` next to its `pubspec.yaml`:

```yaml
use_precompiled_binaries: false
```

Then the prerequisites below apply. A build that fails with "Odin is required; install dev-2026-10 or set ODIN" fell back to source.

Precompiled Linux binaries are built on Ubuntu 22.04 and need glibc 2.35 or newer.

Debug Android source builds compile only the ABIs Flutter asks for (`flutter run` asks for the device's). The x86 emulator ABIs are added only when Gradle runs without Flutter's target platform, for example `./gradlew assembleDebug`.

Source builds need:

- Rust 1.97.1 with the `llvm-tools-preview` component (`rustup component add llvm-tools-preview --toolchain 1.97.1`). `rust/rust-toolchain.toml` selects the version and rustup installs it on first build. Upstream's markdown build step uses its `llvm-nm`, `llvm-objcopy` and `llvm-ar`.
- The Odin compiler `dev-2026-10`, with `ODIN=/path/to/odin` set in the build environment. Upstream's markdown build step needs it.
- At least 8 GB of RAM while compiling `marmot-uniffi`.
- Windows: Strawberry Perl, with `OPENSSL_SRC_PERL` pointing at it (for example `C:\Strawberry\perl\bin\perl.exe`). OpenSSL is built from source and needs a Perl that handles long paths.

## Platform setup

| Platform | Minimum | Notes |
| --- | --- | --- |
| Android | minSdk 26 | Your app needs Android Gradle Plugin 9.0+ (the plugin uses AGP 9's built-in Kotlin), Gradle 9.1+ and JDK 17. The example builds with AGP 9.0.1, Gradle 9.1.0 and JDK 17. The plugin sets up the keyring context itself. Not yet run on an API 26 device. |
| iOS | 18.0 | Keychain, see below. |
| macOS | 15.0 | Keychain, see below. |
| Linux | | A running Secret Service (gnome-keyring or KWallet) on D-Bus at runtime. |
| Windows | | Strawberry Perl for source builds, see above. |

If the Android context is missing, `Marmot.open` throws `StateError('marmot_flutter: Android context not initialised; is the plugin registered?')`.

**Swift Package Manager or CocoaPods (iOS, macOS).** Both work. With Swift Package Manager (Flutter's default) the plugin's Swift package pulls in a prebuilt `MarmotFlutterRust.xcframework` from the `precompiled_<hash>` release; Swift packages can't run cargo, so there is no source build in that mode. With CocoaPods the build downloads the precompiled binary or compiles from source, as described under Install. To build from source, switch your app to CocoaPods:

```yaml
flutter:
  disable-swift-package-manager: true
```

In a path or git checkout of this repo, `just xcframework` builds the xcframework from source instead (needs `ODIN`). It builds macOS arm64 and the arm64 simulator unless you name the Rust targets, for example `just xcframework aarch64-apple-ios` for an iPhone. A local `MarmotFlutterRust.xcframework` in `ios/marmot_flutter` or `macos/marmot_flutter` wins over the download.

**Apple keychain.** The default secret store is the OS keychain. A sandboxed macOS debug app needs only the `network.client` / `network.server` entitlements. Signed or notarized release builds may also need `keychain-access-groups` (not tried yet). On iOS the default keychain has only been tried on an iOS 27.2 simulator. The plugin links `Security` and `SystemConfiguration` and ships upstream's privacy manifest (rendered with product analytics on, see Diagnostics and analytics) as the plugin's resource bundle in both modes (`marmot_flutter_privacy` with CocoaPods, `marmot_flutter_marmot_flutter` with Swift Package Manager).

**Notification service extension (iOS).** An extension runs in its own process and wakes briefly. Open the account with `cursorPersistence: CursorPersistenceFfi.frozen` so it doesn't advance the app's relay cursor, then call `collectNotificationsAfterWake(maxWaitMs: ..., source: NotificationWakeSourceFfi.apnsNse)`, as upstream's guide says. The extension itself is native code outside Flutter. Upstream's guide covers how it shares the root.

**Linux without a desktop session** (headless CI): run under `dbus-run-session` with an unlocked `gnome-keyring-daemon --components=secrets`, or pass your own secret store.

## Diagnostics and analytics (opt-in)

Like upstream's own MarmotKit releases, this package compiles in `otlp-export`, `product-analytics-export` and `app-performance-telemetry`. They're inert by default: nothing is sent until your app asks, and no endpoint is built in.

- **Consent.** Call `usageDiagnosticsSettings`, `setUsageDiagnosticsConsent` and `usageDiagnosticsStatus` on the `Marmot` instance. Product analytics needs consent. Without it, nothing is recorded or sent.
- **Relay telemetry (OTLP).** Export stays off until `export_enabled` is set and your app supplies a valid OTLP endpoint, bearer token and resource attributes at runtime. Enable with `setRelayTelemetrySettings` (deprecated upstream in favour of the consent call); supply the config with `setRelayTelemetryRuntimeConfig` (`RelayTelemetryRuntimeConfigFfi`, `RelayTelemetryResourceFfi`).
- **Product analytics.** Configure your own endpoint and app key with `setProductAnalyticsRuntimeConfig` (`ProductAnalyticsRuntimeConfigFfi`), then use `recordProductEvent`, `setProductAnalyticsActivity` and `flushProductAnalytics`.

The bundled Apple privacy manifest (`PrivacyInfo.xcprivacy`) is upstream's, rendered with product analytics on. It declares analytics and coarse location, since the capability ships. If your app never turns analytics on, check the manifest against your App Store privacy answers. Upstream's White Noise endpoints aren't used here; supply your own.

## Quick start

```dart
import 'package:marmot_flutter/marmot_flutter.dart';

Future<void> main() async {
  await RustLib.init(); // once, before any other call

  const relays = ['wss://relay.us.whitenoise.chat'];
  final marmot = await Marmot.open(
    rootPath: dir, // an app-private directory
    relayUrls: relays,
    options: MarmotOptions(deployment: await marmotDeploymentWhiteNoise()),
  );
  await marmot.start();

  final me = await marmot.login(
    identity: nsec,
    defaultRelays: relays,
    bootstrapRelays: relays,
    inboxRelays: relays,
  );

  final created = await marmot.createGroup(
    accountRef: me.accountIdHex,
    name: 'Team',
    memberRefs: [npub],
  );
  final groupIdHex = created.groupIdHex!; // null when no member was available
  await marmot.sendText(
    accountRef: me.accountIdHex,
    groupIdHex: groupIdHex,
    text: 'hello',
  );

  // Prepared screens, as upstream recommends: one snapshot, then updates.
  final chats = await marmot.openChatListWindow(
    accountRef: me.accountIdHex,
    view: ChatListViewFfi.chats,
  );
  final firstChats = await chats.snapshot();
  chats.watch().listen((snapshot) { /* ... */ });

  final conversation = await marmot.openConversationWindow(
    accountRef: me.accountIdHex,
    groupIdHex: groupIdHex,
    mode: ConversationOpenModeFfi.automatic,
    timeoutMs: 5000,
  );
  final firstPage = await conversation.snapshot();
  conversation.watch().listen((snapshot) { /* ... */ });

  marmot.watchEvents().listen((event) { /* ... */ });

  await marmot.shutdownAndClose();
}
```

Notes:

- `watch()` on any subscription, `marmot.watchEvents()`, `watchTimelineMessages(...)` and the other `watchX` helpers return a `Stream`. Cancelling the listener cancels the upstream subscription.
- A `watchX` helper opens its own subscription and disposes it when the stream ends. Where upstream's `snapshot()` has the same type as `next()`, the stream starts with the snapshot, since initial state only arrives that way. Where the types differ (`watchChatList`, `watchMessages`, ...), the stream only carries `next()` results. For those, call `subscribeX`, `snapshot()` once, then `.watch()`.
- Handles you open yourself (`subscribeX`, `openChatListWindow`, `openConversationWindow`) are yours to `dispose()` when you're done — after `cancel()` and after any `watch()` stream on them has finished. Otherwise the upstream subscription stays registered until the garbage collector finalises the handle.
- `openChatListWindow` and `openConversationWindow` are upstream's prepared screens. API-GUIDE.md marks the raw `subscribeChats`, `subscribeMessages`, `messages` and `chatList` calls "Lower-level". Use them for custom clients only.
- To keep keys somewhere other than the OS keychain, implement `MarmotSecretStore` and pass `MarmotOptions(secretStore: await buildSecretStore(store))`. For an external signer (Amber, NIP-55), implement `MarmotExternalSigner`, wrap it with `buildExternalSigner` and call `loginExternalSigner`. The store or signer moves into the call that receives it, so use one instance per open.
- Upstream calls your store and signer on its own runtime, and each call waits as long as it takes, so a biometric or Amber prompt can stay open. Dart exceptions thrown inside callbacks are caught and returned to Rust as failures. A signer throws `MarmotKitError.externalSignerRejected()` when the user cancels; any other exception reaches your app with its message.
- A store or signer call ends early only if the isolate that built it has died (hot restart, exited isolate).
- Failures are `MarmotKitError`, one sealed exception with a case per upstream variant.
- The example app in `example/` is a complete two-account chat built on the same calls.

## Debugging native crashes

The precompiled Android and Linux libraries are stripped. Their symbols are in the same `precompiled_<hash>` release, as `<target>_libmarmot_flutter.so.debug` (for example `aarch64-linux-android_libmarmot_flutter.so.debug`). The hash is in the build log line "Computed crate hash", and is the name of the `precompiled/<hash>` directory under your app's `build/`.

- Android: rename the file to `libmarmot_flutter.so` in an empty directory and run `ndk-stack -sym <dir>` on the tombstone or logcat crash. For Play Console, zip it as `<abi>/libmarmot_flutter.so` (`arm64-v8a`, `armeabi-v7a`, `x86`, `x86_64`) and upload it as the release's native debug symbols.
- Linux: rename it to `libmarmot_flutter.so.debug` and put it next to `libmarmot_flutter.so` (or in gdb's `debug-file-directory`); gdb finds it from there. For a single address: `addr2line -f -C -e libmarmot_flutter.so.debug <offset>`.

Each `.debug` file has the same build-id as its library. For symbols without a download, build from source with `use_precompiled_binaries: false` in `cargokit_options.yaml`. Apple `.a` files aren't stripped.

## Development

See [MAINTAINING.md](MAINTAINING.md).
