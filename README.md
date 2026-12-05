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

Debug Android builds compile only the ABIs Flutter asks for (`flutter run` asks for the device's). The x86 emulator ABIs are added only when Gradle runs without Flutter's target platform, for example `./gradlew assembleDebug`.

Source builds need:

- Rust 1.97.1 with the `llvm-tools-preview` component (`rustup component add llvm-tools-preview --toolchain 1.97.1`). `rust/rust-toolchain.toml` selects the version and rustup installs it on first build. Upstream's markdown build step uses its `llvm-nm`, `llvm-objcopy` and `llvm-ar`.
- The Odin compiler `dev-2026-10`, with `ODIN=/path/to/odin` set in the build environment. Upstream's markdown build step needs it.
- At least 8 GB of RAM while compiling `marmot-uniffi`.
- Windows: Strawberry Perl, with `OPENSSL_SRC_PERL` pointing at it (for example `C:\Strawberry\perl\bin\perl.exe`). OpenSSL is built from source and needs a Perl that handles long paths.

## Platform setup

Flutter 3.47.8 or newer.

| Platform | Minimum | Notes |
| --- | --- | --- |
| Android | minSdk 26 | Your app needs Android Gradle Plugin 9.0+ (the plugin uses AGP 9's built-in Kotlin), Gradle 9.1+ and JDK 17. The example builds with AGP 9.0.1, Gradle 9.1.0 and JDK 17. The plugin sets up the keyring context itself. Not yet run on an API 26 device. |
| iOS | 18.0 | Keychain, see below. |
| macOS | 15.0 | Keychain, see below. |
| Linux | | A running Secret Service (gnome-keyring or KWallet) on D-Bus at runtime. |
| Windows | | Experimental: not an upstream target. Strawberry Perl for source builds, see above. |

If the Android context is missing, every `Marmot` constructor throws a `StateError` naming itself, for example `StateError('marmot_flutter: Android context not initialised for Marmot.newWithConfiguration; is the plugin registered?')`.

**Swift Package Manager or CocoaPods (iOS, macOS).** Both work. With Swift Package Manager (Flutter's default) the plugin's Swift package pulls in a prebuilt `MarmotFlutterRust.xcframework` from the `precompiled_<hash>` release; Swift packages can't run cargo, so there is no source build in that mode. With CocoaPods the build downloads the precompiled binary or compiles from source, as described under Install. To build from source, switch your app to CocoaPods:

```yaml
flutter:
  disable-swift-package-manager: true
```

In a path or git checkout of this repo, `just xcframework` builds the xcframework from source instead (needs `ODIN`). It builds macOS arm64 and the arm64 simulator unless you name the Rust targets, for example `just xcframework aarch64-apple-ios` for an iPhone. A local `MarmotFlutterRust.xcframework` in `ios/marmot_flutter` or `macos/marmot_flutter` wins over the download.

**Apple keychain.** The default secret store is the OS keychain. A sandboxed macOS debug app needs only the `network.client` / `network.server` entitlements. Signed or notarized release builds may also need `keychain-access-groups` (not tried yet). On iOS the default keychain has only been tried on an iOS 27.2 simulator. The plugin links `Security` and `SystemConfiguration` and ships upstream's privacy manifest (see [Diagnostics and analytics](#diagnostics-and-analytics-opt-in)) as the plugin's resource bundle in both modes (`marmot_flutter_privacy` with CocoaPods, `marmot_flutter_marmot_flutter` with Swift Package Manager).

**Linux without a desktop session** (headless CI): run under `dbus-run-session` with an unlocked `gnome-keyring-daemon --components=secrets`, or pass your own secret store.

**Windows.** Upstream builds no Windows bindings and plans none ([map-platforms.md](https://github.com/marmot-protocol/mdk/blob/v0.20.0/docs/marmot-architecture/review/map-platforms.md#L28), §1 and observation 3). On Windows, owner-only file permissions are a no-op and replacing an account file isn't atomic. Precompiled Windows binaries are still published. Keep the root under `%LOCALAPPDATA%` (see below).

## Storage location and backups (required)

Keep the Marmot root out of iCloud, Time Machine and Android auto-backup. Attachments are encrypted with device-bound keys, so a restored copy can't be read, and each account's `handoff/` folder holds plaintext copies lent to OS surfaces ([upstream README](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L481-L484), [ATTACHMENT-ACCESS.md](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/ATTACHMENT-ACCESS.md#L114-L118)). The plugin doesn't do it for you. The example app does; copy from it.

**iOS and macOS.** Create the root and set `isExcludedFromBackup` on it before Dart runs: in `application(_:didFinishLaunchingWithOptions:)` on iOS, `applicationWillFinishLaunching(_:)` on macOS. For a root at `getApplicationSupportDirectory()` + `/marmot`:

```swift
var root = try FileManager.default.url(
  for: .applicationSupportDirectory, in: .userDomainMask, appropriateFor: nil, create: true
).appendingPathComponent("marmot", isDirectory: true)
try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
var values = URLResourceValues()
values.isExcludedFromBackup = true
try root.setResourceValues(values)
```

On macOS, `getApplicationSupportDirectory()` adds your bundle id, so append `Bundle.main.bundleIdentifier!` before `marmot` (see `example/macos/Runner/AppDelegate.swift`).

**Android.** `getApplicationSupportDirectory()` is `filesDir`, the `file` backup domain. Point `<application>` in `AndroidManifest.xml` at two rule files:

```xml
<application
    android:dataExtractionRules="@xml/data_extraction_rules"
    android:fullBackupContent="@xml/backup_rules"
    ...>
```

`res/xml/data_extraction_rules.xml` (Android 12+):

```xml
<data-extraction-rules>
    <cloud-backup>
        <exclude domain="file" path="marmot/"/>
    </cloud-backup>
    <device-transfer>
        <exclude domain="file" path="marmot/"/>
    </device-transfer>
</data-extraction-rules>
```

`res/xml/backup_rules.xml` (Android 11 and older):

```xml
<full-backup-content>
    <exclude domain="file" path="marmot/"/>
</full-backup-content>
```

**Windows.** Put the root under `%LOCALAPPDATA%`, for example `%LOCALAPPDATA%\<your app>\marmot`. Don't use `getApplicationSupportDirectory()` there: it returns Roaming AppData (`path_provider_windows` 2.3.0, line 120), which follows the user to other machines. Never use Documents or OneDrive either.

**Downgrades** aren't supported: 0.20.0 migrates the account database one way ([0.20.0 integration guide](https://github.com/marmot-protocol/mdk/blob/v0.20.0/docs/integration/0.20.0.md#L19-L21)). Update every process that opens the root together.

## Quick start

```dart
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:marmot_flutter/marmot_flutter.dart';
import 'package:path_provider/path_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await RustLib.init(); // once, before any other call

  // Excluded from backups, see above. On Windows, use %LOCALAPPDATA% instead.
  final root = '${(await getApplicationSupportDirectory()).path}/marmot';

  const relays = ['wss://relay.example.com']; // your relays
  final marmot = await Marmot.newWithConfiguration(
    rootPath: root,
    relayUrls: relays,
    options: MarmotOptions(
      deployment: marmotDeploymentNeutral(),
      clientName: 'my_app',
      devicePlatform: Platform.operatingSystem,
    ),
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
  final chatUpdates = chats.watch().listen((snapshot) { /* ... */ });

  final conversation = await marmot.openConversationWindow(
    accountRef: me.accountIdHex,
    groupIdHex: groupIdHex,
    mode: ConversationOpenModeFfi.automatic,
    timeoutMs: 5000,
  );
  final firstPage = await conversation.snapshot();
  final pageUpdates = conversation.watch().listen((snapshot) { /* ... */ });

  final events = marmot.watchEvents().listen((event) { /* ... */ });

  // Done: cancel the listeners, dispose the windows, then close the runtime.
  await chatUpdates.cancel();
  await pageUpdates.cancel();
  await events.cancel();
  chats.dispose();
  conversation.dispose();
  await marmot.shutdownAndClose();
}
```

Notes:

- `watch()` on any subscription, `marmot.watchEvents()`, `watchTimelineMessages(...)` and the other `watchX` helpers return a `Stream`. Cancelling the listener cancels the upstream subscription.
- A `watchX` helper opens its own subscription and disposes it when the stream ends. Where upstream's `snapshot()` has the same type as `next()`, the stream starts with the snapshot, since initial state only arrives that way. Where the types differ (`watchChatList`, `watchMessages`, ...), the stream only carries `next()` results. For those, call `subscribeX`, `snapshot()` once, then `.watch()`.
- Handles you open yourself (`subscribeX`, `openChatListWindow`, `openConversationWindow`) are yours to `dispose()` when you're done — after `cancel()` and after any `watch()` stream on them has finished. Otherwise the upstream subscription stays registered until the garbage collector finalises the handle.
- `openChatListWindow` and `openConversationWindow` are upstream's prepared screens. API-GUIDE.md marks the raw `subscribeChats`, `subscribeMessages`, `messages` and `chatList` calls "Lower-level". Use them for custom clients only.
- To keep keys somewhere other than the OS keychain, implement upstream's `SecretStore` and pass `MarmotOptions(secretStore: DartSecretStore.of(store))`. `loadSecret` throws `MarmotKitError.secretNotFound(details: ...)` when the account has no key. For an external signer (Amber, NIP-55), implement `ExternalAccountSignerFfi` and pass `DartExternalAccountSigner.of(signer)` to `loginExternalSigner`. Wrap once and pass the same handle to every open and every call, as upstream's hosts do.
- Upstream calls your store and signer on its own runtime, and each call waits as long as it takes, so a biometric or Amber prompt can stay open. A `MarmotKitError` you throw reaches upstream as is: a signer throws `MarmotKitError.externalSignerRejected()` when the user cancels, a locked store throws `MarmotKitError.keystoreUnavailable(details: ...)`. Any other exception reaches it as its text (`'$e'`), as `KeystoreUnavailable` from a store and `Runtime` from a signer. The error your call then fails with is upstream's pick, with that text inside.
- A store or signer call ends early only if the isolate that built it has died (hot restart, exited isolate).
- Failures are `MarmotKitError`, one sealed exception with a case per upstream variant.
- The example app in `example/` is a complete two-account chat built on the same calls.

## App lifecycle

On iOS and Android, await `shutdownAndClose()` when the app goes to the background, and open a new runtime when it comes back ([upstream README](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L203-L206)). It closes storage and releases the root's lock. iOS kills a suspended app that holds a file lock in a shared App Group container ([map-platforms.md](https://github.com/marmot-protocol/mdk/blob/v0.20.0/docs/marmot-architecture/review/map-platforms.md#L61-L63)).

```dart
late final lifecycle = AppLifecycleListener(
  onPause: close,
  onDetach: close,
  onResume: reopen,
);

Future<void> close() async {
  // Cancel your listeners and dispose your windows first.
  await marmot.shutdownAndClose();
}

Future<void> reopen() async {
  marmot = await Marmot.newWithConfiguration(rootPath: root, relayUrls: relays, options: options);
  await marmot.setRuntimeBackupBackgroundConditions(wifi: onWifi, charging: charging);
  await marmot.start();
  // Then open your windows and subscriptions again, on the new instance.
}
```

- Every handle from the old instance is dead after the close, and reads on it fail.
- Don't let a reopen start before the close has finished. `example/lib/main.dart` chains them.
- Every `Marmot` constructor survives a Flutter hot restart: an instance left by the old isolate is shut down and replaced with your arguments. While its isolate is alive, another open of the same root fails with `RuntimeBusy`.
- On desktop, keep the runtime open while the app runs and close it when the window closes (`onExitRequested`).

Two more calls belong here:

- `notifyConnectivityRestored()` after the device gets a usable connection back, for example from `connectivity_plus`'s `onConnectivityChanged`. It cuts short the retry backoff of queued outbound work ([API-GUIDE.md](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/API-GUIDE.md#L1831-L1835)).
- `setRuntimeBackupBackgroundConditions(wifi:, charging:)` once per runtime, before `start()`, and again on every change (`connectivity_plus`, `battery_plus`). Background backups run only on Wi-Fi while charging, and a new runtime starts with both off, so call it again after every reopen ([upstream README](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L2106-L2109)).

## Deployment and keychain service

`MarmotOptions.deployment` holds the services your users rely on: recovery relays, discovery indexers, media and image servers, Open Ranking, the moderation label namespace, and the keychain service used when you pass no secret store ([upstream README](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L429-L437)). Start from a preset and change what differs:

- `marmotDeploymentNeutral()` has no services and the keychain service `org.marmot-protocol.mdk`. The quick start uses it. New groups are text-only until you add media servers.
- `marmotDeploymentWhiteNoise()` is White Noise's. White Noise apps use it. Don't ship another app on it unchanged: on macOS, Linux and Windows the OS keychain is per user, not per app, so two apps with the same `keychainService` read and write the same entries.

Give your app its own keychain service. flutter_rust_bridge records have no `copyWith`, so copy the preset field by field:

```dart
final neutral = marmotDeploymentNeutral();
final deployment = MarmotDeploymentFfi(
  recoveryOperatedRelays: neutral.recoveryOperatedRelays,
  discoveryIndexerRelays: neutral.discoveryIndexerRelays,
  newGroupMediaEndpoints: neutral.newGroupMediaEndpoints,
  groupImageEndpoint: neutral.groupImageEndpoint,
  profileImageEndpoint: neutral.profileImageEndpoint,
  openRanking: neutral.openRanking,
  moderationLabelNamespace: neutral.moderationLabelNamespace,
  keychainService: 'com.example.my_app',
  relayEventLimits: neutral.relayEventLimits,
);
```

**Never change `keychainService` after release: secrets stored under the old name are stranded.** Switching presets changes it too. Pass the same deployment to every runtime you open, background ones included.

## Runtime options

`MarmotOptions` also takes a relay policy, cursor persistence, a secret store, an attachment mode and these ([upstream README](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L376)):

- `clientName`: your app's short name. Key packages you publish carry it. Pass it to every runtime you open, background ones included (upstream README lines [186-187](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L186-L187) and [413-414](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L413-L414)).
- `devicePlatform`: a short platform name such as `iOS`; `Platform.operatingSystem` works. With `clientName`, it fills this device's row on the account's Devices screen ([upstream README](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L1795)).

`inboxRelays` on `login`, `loginExternalSigner` and the `createIdentity` calls is required in Dart. Pass `const []` for upstream's default: upstream's empty-list default doesn't carry over to Dart (`api/surface.txt` lists it under `defaults-not-carried`).

## Push notifications and background processes

Full background support is a known gap.

- **iOS notification service extension.** An extension can't call this package: it's its own native process, with no Flutter engine. Link upstream's MarmotKit at `marmotkit-v0.20.0` (the tag in `MARMOT_VERSION`) into the extension, and keep the root in an App Group container that both the app and the extension open. In Dart, get the container with `path_provider_foundation`'s `getContainerPath(appGroupIdentifier:)`, and exclude the root there from backups too. The extension opens with a frozen cursor, so it doesn't advance the app's relay cursor, then calls `collectNotificationsAfterWake` with the `apnsNse` source.
- **Android FCM.** A `firebase_messaging` background handler runs in a second isolate of the same process. While the UI isolate holds the root, opening it there fails with `RuntimeBusy`, and the other way round. Handle the wake in the isolate that holds `Marmot`: `collectNotificationsAfterWake` with `NotificationWakeSourceFfi.fcmDataMessage`.
- Ship the same version in every process that opens the root ([upstream README](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L1730-L1733)). An older extension can't read an account that uses device groups, and database migrations only go forward.

## Diagnostics and analytics (opt-in)

Like upstream's MarmotKit releases, this package compiles in `otlp-export`, `product-analytics-export` and `app-performance-telemetry`. Nothing is recorded or sent until the user consents. One "share usage and diagnostics" choice covers both exporters. In upstream's order ([usage-diagnostics.md](https://github.com/marmot-protocol/mdk/blob/v0.20.0/docs/marmot-architecture/usage-diagnostics.md#L13-L20)):

1. Before `start()`, and before you ask the user, supply both exporter configurations: `setRelayTelemetryRuntimeConfig` for OTLP (`RelayTelemetryRuntimeConfigFfi`, `RelayTelemetryResourceFfi`) and `setProductAnalyticsRuntimeConfig` for analytics (`ProductAnalyticsRuntimeConfigFfi`; its `registry` is your app's complete event registry).
2. Read `usageDiagnosticsSettings()` to render the choice. Show upstream's disclosure, your operator and the operator's retention policy. The disclosure isn't exported to Dart, so copy it (`USAGE_DIAGNOSTICS_DISCLOSURE` in `crates/marmot-observability/src/product_analytics/mod.rs`):

   > Optional usage and diagnostics helps the app operator understand feature use and reliability. Usage contains approved, bucketed activity and temporary session IDs, without message contents or account/group identifiers. Our Aptabase server receives your IP address, uses IP/user-agent information for daily activity grouping, and adds approximate country/region. Diagnostics includes a random installation identifier stable until you turn sharing off. Turning this off stops both pipelines; already transmitted data cannot be recalled. Audit logging is separate. Retention depends on the operator's verified deployment settings.

3. Call `setUsageDiagnosticsConsent(enabled: true)` only after the user explicitly says yes. Consent is the gate; `false` revokes both exporters. The deprecated `setRelayTelemetrySettings` can't grant it ([usage-diagnostics.md](https://github.com/marmot-protocol/mdk/blob/v0.20.0/docs/marmot-architecture/usage-diagnostics.md#L29-L31)).
4. Use separate Aptabase apps and keys for staging and production. Nothing falls back to the production key ([usage-diagnostics.md](https://github.com/marmot-protocol/mdk/blob/v0.20.0/docs/marmot-architecture/usage-diagnostics.md#L66-L71)).

Then record with `recordProductEvent`, `setProductAnalyticsActivity` and `flushProductAnalytics`, and read `usageDiagnosticsStatus()`. For performance, `recordHostPerformance` takes every host stage you can observe, and `setStartupDiagnosticsEnabled` turns on in-memory startup capture while you investigate ([upstream README](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L264-L282)).

Upstream's MarmotKit releases compile in an OTLP endpoint (`https://otlp.ipf.dev/v1/metrics`, from [`marmotkit-endpoints.env`](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/marmotkit-endpoints.env)). This package's binaries carry no endpoint, so supply your own.

**Apple privacy manifest.** The bundled `PrivacyInfo.xcprivacy` is upstream's, rendered with product analytics on. It declares analytics and coarse location, since the capability ships. If your app never turns analytics on, check the manifest against your App Store privacy answers. It doesn't declare DiskSpace: SQLCipher calls `statfs`/`fstatfs`, and upstream hasn't settled the reason. Resolve that before App Store submission ([apple-privacy/README.md](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/apple-privacy/README.md#L145-L148), "White Noise adoption", step 4).

## Debugging native crashes

The precompiled Android and Linux libraries are stripped. Their symbols are in the same `precompiled_<hash>` release, as `<target>_libmarmot_flutter.so.debug` (for example `aarch64-linux-android_libmarmot_flutter.so.debug`). The hash is in the build log line "Computed crate hash", and is the name of the `precompiled/<hash>` directory under your app's `build/`.

- Android: rename the file to `libmarmot_flutter.so` in an empty directory and run `ndk-stack -sym <dir>` on the tombstone or logcat crash. For Play Console (not tried yet), zip it as `<abi>/libmarmot_flutter.so` and upload it as the release's native debug symbols. The ABI for each target: `aarch64-linux-android` → `arm64-v8a`, `armv7-linux-androideabi` → `armeabi-v7a`, `i686-linux-android` → `x86`, `x86_64-linux-android` → `x86_64`.
- Linux: rename it to `libmarmot_flutter.so.debug` and put it next to `libmarmot_flutter.so` (or in gdb's `debug-file-directory`); gdb finds it from there. For a single address: `addr2line -f -C -e libmarmot_flutter.so.debug <offset>`.

Each `.debug` file has the same build-id as its library. For symbols without a download, build from source with `use_precompiled_binaries: false` in `cargokit_options.yaml`. Apple `.a` files aren't stripped. The Swift Package Manager xcframework's dylibs are stripped of local symbols (`strip -x`).

## Licences

MIT, see [LICENSE](LICENSE). [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md) lists the licences of the Rust crates in the native binaries; if your app shows licences, add them with `LicenseRegistry.addLicense`.

## Development

See [CONTRIBUTING.md](CONTRIBUTING.md) and [MAINTAINING.md](MAINTAINING.md). Report vulnerabilities privately, as in [SECURITY.md](SECURITY.md).
