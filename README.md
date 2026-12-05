# marmot_flutter

End-to-end encrypted group messaging for Flutter, built on the [Marmot protocol](https://github.com/marmot-protocol/marmot) (MLS over Nostr). It wraps upstream's `marmot-uniffi` crate through `flutter_rust_bridge`, so the Dart API is upstream's API.

A pure-Dart `marmot_dart` core (for CLIs and backends) is planned; no date.

Pinned upstream: `marmot-uniffi` `v0.20.0` (see `MARMOT_VERSION`). Upgrading from 0.0.x? Read [MIGRATION.md](MIGRATION.md).

- Dart names are upstream's names in lowerCamelCase, the spelling Kotlin and Swift use. Types keep upstream's names (`AccountSummaryFfi`, `MarmotKitError`, ...).
- Upstream's reference for the pinned tag is the release asset `API-REFERENCE.md` of tag `marmotkit-v0.20.0`: <https://github.com/marmot-protocol/mdk/releases/download/marmotkit-v0.20.0/API-REFERENCE.md>. The guide that says which API to pick is [API-GUIDE.md](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/API-GUIDE.md). For another pin, replace `v0.20.0` with the tag in `MARMOT_VERSION`.
- [COVERAGE.md](COVERAGE.md) lists what is exposed.

## Install

```yaml
dependencies:
  marmot_flutter: ^1.0.0
```

or `flutter pub add marmot_flutter`.

The Rust library comes as signed precompiled binaries (published as GitHub releases `precompiled_<hash>` of this repository and verified against the public key in `rust/cargokit.yaml`) or is built from source. Cargokit's default applies: with no `rustup` on the machine the build downloads the precompiled binary; with `rustup` it builds from source, unless your app has a `cargokit_options.yaml` next to its `pubspec.yaml` containing `use_precompiled_binaries: true`. If no binary is published for the current sources and target, the build falls back to source (and fails without `rustup`). Precompiled Linux binaries are built on Ubuntu 22.04 and need glibc 2.35 or newer.

To use the binaries when `rustup` is installed, put this in `cargokit_options.yaml` next to your app's `pubspec.yaml`:

```yaml
use_precompiled_binaries: true
```

If a build fails with "Odin is required; install dev-2026-10 or set ODIN", it fell back to source: either add that file or install the source-build prerequisites below.

Source builds need:

- Rust 1.97.1 (`rust/rust-toolchain.toml` selects it; rustup installs it on first build) with the `llvm-tools-preview` component (`rustup component add llvm-tools-preview --toolchain 1.97.1`); upstream's markdown build step uses its `llvm-nm`, `llvm-objcopy` and `llvm-ar`.
- The Odin compiler `dev-2026-10`, with `ODIN=/path/to/odin` set in the build environment. Upstream's markdown build step needs it.
- At least 8 GB of RAM while compiling `marmot-uniffi`.
- Windows: Strawberry Perl, with `OPENSSL_SRC_PERL` pointing at it (for example `C:\Strawberry\perl\bin\perl.exe`). OpenSSL is built from source and needs a Perl that handles long paths.

## Platform setup

| Platform | Minimum | Notes |
| --- | --- | --- |
| Android | minSdk 26 | The consuming app needs Android Gradle Plugin 9.0 or newer (the plugin relies on AGP 9's built-in Kotlin), Gradle 9.1 or newer and JDK 17 (the example app builds with AGP 9.0.1, Gradle 9.1.0 and JDK 17). The plugin initialises the keyring context itself. API 26 itself has not been verified on a device. |
| iOS | 18.0 | Keychain, see below. |
| macOS | 15.0 | Keychain, see below. |
| Linux | | A running Secret Service (gnome-keyring or KWallet) on D-Bus at runtime. |
| Windows | | Strawberry Perl for source builds, see above. |

If the Android context is missing, `Marmot.open` throws `StateError('marmot_flutter: Android context not initialised; is the plugin registered?')`.

**Apple keychain.** The default secret store is the OS keychain. A sandboxed macOS debug app worked with only the `network.client` / `network.server` entitlements. Signed or notarized release builds may need the `keychain-access-groups` entitlement; that is untested. The iOS default-keychain path was tested on an iOS 27.2 simulator only. The plugin links `Security` and `SystemConfiguration` and ships upstream's privacy manifest (rendered with product analytics on, see Diagnostics and analytics) as the resource bundle `marmot_flutter_privacy`.

**Notification service extension (iOS).** An extension runs in its own process and wakes briefly. Per upstream's guide it should open the account with `cursorPersistence: CursorPersistenceFfi.frozen`, so it does not advance the app's relay cursor, and call `collectNotificationsAfterWake(maxWaitMs: ..., source: NotificationWakeSourceFfi.apnsNse)`. Both exist in this package's API, but the extension itself is native code outside Flutter; check upstream's guide for how it shares the root.

**Linux without a desktop session** (headless CI): run under `dbus-run-session` with an unlocked `gnome-keyring-daemon --components=secrets`, or pass your own secret store.

## Diagnostics and analytics (opt-in)

Like upstream's own MarmotKit releases, this package compiles in `otlp-export`, `product-analytics-export` and `app-performance-telemetry`. They are inert by default: nothing is sent until your app asks for it, and no endpoint is built in.

- **Consent.** Call `usageDiagnosticsSettings`, `setUsageDiagnosticsConsent` and `usageDiagnosticsStatus` on the `Marmot` instance. Product analytics is consent-gated; without consent nothing is recorded or sent.
- **Relay telemetry (OTLP).** Export stays off until `export_enabled` is set (`setRelayTelemetrySettings`, deprecated upstream in favour of the consent call) and your app supplies a valid OTLP endpoint, bearer token and resource attributes at runtime with `setRelayTelemetryRuntimeConfig` (`RelayTelemetryRuntimeConfigFfi`, `RelayTelemetryResourceFfi`).
- **Product analytics.** Configure your own endpoint and app key with `setProductAnalyticsRuntimeConfig` (`ProductAnalyticsRuntimeConfigFfi`), then use `recordProductEvent`, `setProductAnalyticsActivity` and `flushProductAnalytics`.

The bundled Apple privacy manifest (`PrivacyInfo.xcprivacy`) is upstream's, rendered with product analytics on, so it declares analytics and coarse location because the capability ships. If your app never enables it, review the manifest against your own App Store privacy answers. Upstream's White Noise endpoints are not used here; supply your own.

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

- `watch()` on any subscription, and `marmot.watchEvents()` / `watchTimelineMessages(...)` and the other `watchX` helpers, return a `Stream`; cancelling the listener cancels the upstream subscription.
- A `watchX` helper opens its own subscription and disposes it when the stream ends. Where upstream's `snapshot()` has the same type as `next()`, the stream starts with the snapshot (initial state arrives only that way). Where the types differ (for example `watchChatList`, `watchMessages`), the stream carries `next()` results only: call `subscribeX`, `snapshot()` once, then `.watch()`.
- Subscription handles you open yourself (`subscribeX`, `openChatListWindow`, `openConversationWindow`) are yours: call `dispose()` on them when you are done (after `cancel()`, and once any `watch()` stream on them has finished), or the upstream subscription stays registered until the garbage collector finalises the handle.
- `openChatListWindow` and `openConversationWindow` are upstream's prepared screens. The raw `subscribeChats`, `subscribeMessages`, `messages`, `chatList` calls are marked "Lower-level" in API-GUIDE.md; use them for custom clients only.
- To keep keys somewhere other than the OS keychain, implement `MarmotSecretStore` and pass `MarmotOptions(secretStore: await buildSecretStore(store))`. For an external signer (Amber, NIP-55), implement `MarmotExternalSigner`, wrap it with `buildExternalSigner` and call `loginExternalSigner`. The store or signer is moved into the call that receives it: use one instance per open.
- Your `MarmotSecretStore` must not block. Upstream calls it on its own runtime, and a call that does not return is cut off after 10 seconds. Dart exceptions thrown inside callbacks are caught and returned to Rust as failures.
- Failures are `MarmotKitError`, one sealed exception with a case per upstream variant.
- The example app in `example/` is a complete two-account chat built on the same calls.

## Development

See [MAINTAINING.md](MAINTAINING.md).
