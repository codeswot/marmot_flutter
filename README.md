# marmot_flutter

[![pub package](https://img.shields.io/pub/v/marmot_flutter.svg)](https://pub.dev/packages/marmot_flutter)
[![CI](https://github.com/codeswot/marmot_flutter/actions/workflows/ci.yml/badge.svg)](https://github.com/codeswot/marmot_flutter/actions/workflows/ci.yml)

End-to-end encrypted group messaging for Flutter, built on the [Marmot protocol](https://github.com/marmot-protocol/marmot) (MLS over Nostr). It wraps upstream's `marmot-uniffi` `v0.20.0` through `flutter_rust_bridge`, so the Dart API is upstream's API and upstream's guides apply as written.

Upgrading from 0.0.x? Read [MIGRATION.md](MIGRATION.md).

## Features

- **Encrypted groups**: create groups, invite members, send text, replies, reactions, edits, deletes and media attachments.
- **Prepared screens**: chat list and conversation windows give one snapshot, then a `Stream` of updates.
- **Keys**: the OS keychain by default, your own `SecretStore`, or an external signer (Amber, NIP-55).
- **Push wakes**: collect notifications after an FCM or APNs wake.
- **Opt-in diagnostics**: usage analytics and OTLP metrics, off until the user consents.
- **No Rust toolchain needed**: signed precompiled binaries for every platform, Swift Package Manager or CocoaPods on Apple.
- **Hot restart safe**: a runtime left by the old isolate is shut down and replaced.

## Platform support

| Android | iOS | macOS | Linux | Windows |
| --- | --- | --- | --- | --- |
| minSdk 26, AGP 9+ | 18.0 | 15.0 | glibc 2.35, Secret Service | Experimental |

Flutter 3.47.8 or newer. Requirements per platform: [Platform setup](docs/platform-setup.md).

## Install

```sh
flutter pub add marmot_flutter
```

The build downloads a signed, precompiled native library for your target. It compiles from source only when no binary matches; see [Building from source](docs/building-from-source.md).

## Quick start

```dart
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:marmot_flutter/marmot_flutter.dart';
import 'package:path_provider/path_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await RustLib.init(); // once, before any other call

  // Exclude from backups (docs/storage.md); on Windows use %LOCALAPPDATA%.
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
    identity: nsec, // the user's nsec
    defaultRelays: relays,
    bootstrapRelays: relays,
    inboxRelays: relays,
  );

  final created = await marmot.createGroup(
    accountRef: me.accountIdHex,
    name: 'Team',
    memberRefs: [npub], // the people to invite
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

  final eventsSub = await marmot.subscribeEvents();
  final events = eventsSub.watch().listen((event) { /* ... */ });

  // Done: cancel the listeners, dispose the handles, then close the runtime.
  await chatUpdates.cancel();
  await pageUpdates.cancel();
  await events.cancel();
  chats.dispose();
  conversation.dispose();
  eventsSub.dispose();
  await marmot.shutdownAndClose();
}
```

[`example/`](example) is a complete two-account chat built on the same calls.

## Using the API

- **Names**: upstream's names in lowerCamelCase, the spelling Kotlin and Swift use. Types keep upstream's names (`AccountSummaryFfi`, `MarmotKitError`, ...).
- **Snapshot, then watch**: initial state arrives through `snapshot()`; call it once before `watch()`. `watch()` on any subscription returns a `Stream` of its `next()` results, and `watchUpdates()` one of its `nextUpdate()` results where upstream has it (`ChatListSubscription`, `TimelineMessagesSubscription`, `UserSearchSubscription`).
- **One stream per handle**: `watch()` or `watchUpdates()`, as upstream asks for one receive loop each. A second stream on the same handle errors with a `StateError`, even after the first has ended.
- **You own the handles** (`subscribeX`, `openChatListWindow`, `openConversationWindow`): `dispose()` each when you're done, after any `watch()` stream on it has finished. Otherwise the upstream subscription stays registered until the garbage collector finalises the handle.
- **`cancel()` is final**: it ends the handle's receives for good, and a stream listener's `cancel()` calls it. Upstream's Swift cancellation adapters only cancel the waiting task and leave the subscription open.
- **Prepared screens first**: API-GUIDE.md marks the raw `subscribeChats`, `subscribeMessages`, `messages` and `chatList` calls "Lower-level". Use them for custom clients only.
- **Errors**: failures are `MarmotKitError`, one sealed exception with a case per upstream variant.
- **`inboxRelays` is required** on `login`, `loginExternalSigner` and the `createIdentity` calls. Pass `const []` for upstream's default: upstream's empty-list default doesn't carry over to Dart (`api/surface.txt` lists it under `defaults-not-carried`).

## Before you ship

- [ ] Exclude the Marmot root from iCloud, Time Machine and Android auto-backup. Required: [Storage and backups](docs/storage.md).
- [ ] Give your app its own `keychainService`, and never change it after release: [Configuration](docs/configuration.md#keychain-service).
- [ ] Pass the same deployment and `clientName` to every runtime you open, background ones included.
- [ ] On iOS and Android, close the runtime when the app goes to the background: [App lifecycle](docs/lifecycle.md).
- [ ] Ship the same version in every process that opens the root: [Push and background](docs/push-and-background.md).
- [ ] Ask before turning on diagnostics, and check the Apple privacy manifest against your App Store answers: [Diagnostics](docs/diagnostics.md).
- [ ] Show the native licences: [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md) lists the Rust crates in the binaries; add them with `LicenseRegistry.addLicense`.

## Guides

| Guide | Covers |
| --- | --- |
| [Platform setup](docs/platform-setup.md) | Android Gradle, Swift Package Manager or CocoaPods, Apple keychain, headless Linux, Windows |
| [Storage and backups](docs/storage.md) | Where the root goes and how to exclude it from backups, per platform |
| [App lifecycle](docs/lifecycle.md) | Closing and reopening, hot restart, connectivity, background backups |
| [Configuration](docs/configuration.md) | Deployment presets, keychain service, `clientName`, `devicePlatform` |
| [Secret stores and signers](docs/secret-stores.md) | Your own `SecretStore`, external signers, how their errors reach upstream |
| [Push and background](docs/push-and-background.md) | iOS notification service extensions, Android FCM |
| [Diagnostics](docs/diagnostics.md) | Consent, exporters, endpoint, Apple privacy manifest |
| [Building from source](docs/building-from-source.md) | Opting out of precompiled binaries, prerequisites |
| [Debugging native crashes](docs/debugging-native-crashes.md) | Symbol files for Android and Linux |

## API reference

- Upstream's [API-REFERENCE.md](https://github.com/marmot-protocol/mdk/releases/download/marmotkit-v0.20.0/API-REFERENCE.md) for tag `marmotkit-v0.20.0`, and [API-GUIDE.md](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/API-GUIDE.md), which says which call to pick. The pinned tag is in [`MARMOT_VERSION`](MARMOT_VERSION).
- [COVERAGE.md](COVERAGE.md) lists what's exposed.

## Help and contributing

- Questions and bugs: [GitHub issues](https://github.com/codeswot/marmot_flutter/issues).
- Vulnerabilities: report privately, as in [SECURITY.md](SECURITY.md).
- Working on the package: [CONTRIBUTING.md](CONTRIBUTING.md) and [MAINTAINING.md](MAINTAINING.md).

## License

MIT, see [LICENSE](LICENSE).
