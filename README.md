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

### 1. Open the runtime

Call `RustLib.init()` once, then open a `Marmot` on a folder your app owns.

```dart
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:marmot_flutter/marmot_flutter.dart';
import 'package:path_provider/path_provider.dart';

const relays = ['wss://relay.example.com'];

Future<Marmot> openMarmot() async {
  WidgetsFlutterBinding.ensureInitialized();
  await RustLib.init();

  final support = await getApplicationSupportDirectory();
  final marmot = await Marmot.newWithConfiguration(
    rootPath: '${support.path}/marmot',
    relayUrls: relays,
    options: MarmotOptions(
      deployment: marmotDeploymentNeutral(),
      clientName: 'my_app',
      devicePlatform: Platform.operatingSystem,
    ),
  );
  await marmot.start();
  return marmot;
}
```

### 2. Log in

```dart
final me = await marmot.login(
  identity: nsec,
  defaultRelays: relays,
  bootstrapRelays: relays,
  inboxRelays: relays,
);
```

### 3. Create a group and send a message

```dart
final group = await marmot.createGroup(
  accountRef: me.accountIdHex,
  name: 'Team',
  memberRefs: [friendNpub],
);
final groupIdHex = group.groupIdHex!; // null when no member was available

await marmot.sendText(
  accountRef: me.accountIdHex,
  groupIdHex: groupIdHex,
  text: 'hello',
);
```

### 4. Show the chats and messages

The chat list and conversation windows give one snapshot, then a `Stream` of updates.

```dart
final chats = await marmot.openChatListWindow(
  accountRef: me.accountIdHex,
  view: ChatListViewFfi.chats,
);
final chatList = await chats.snapshot();
final chatUpdates = chats.watch().listen((update) {
  // rebuild the list
});

final conversation = await marmot.openConversationWindow(
  accountRef: me.accountIdHex,
  groupIdHex: groupIdHex,
  mode: ConversationOpenModeFfi.automatic,
  timeoutMs: 5000,
);
final messages = await conversation.snapshot();
final messageUpdates = conversation.watch().listen((update) {
  // rebuild the messages
});
```

### 5. Clean up

Cancel the listeners, dispose the windows, then close the runtime.

```dart
await chatUpdates.cancel();
await messageUpdates.cancel();
chats.dispose();
conversation.dispose();
await marmot.shutdownAndClose();
```

[`example/`](example) is a complete two-account chat built on the same calls.

> **Before release:** exclude the Marmot root from backups ([Storage and backups](docs/storage.md)), and give your app its own `keychainService` that never changes ([Configuration](docs/configuration.md#keychain-service)). A restored backup can't be read, and a renamed keychain service strands the secrets stored under the old name.

## Using the API

- **Names**: upstream's names in lowerCamelCase, the spelling Kotlin and Swift use. Types keep upstream's names (`AccountSummaryFfi`, `MarmotKitError`, ...).
- **Snapshot, then watch**: initial state arrives through `snapshot()`; call it once before `watch()`. `watch()` on any subscription returns a `Stream` of its `next()` results, and `watchUpdates()` one of its `nextUpdate()` results where upstream has it (`ChatListSubscription`, `TimelineMessagesSubscription`, `UserSearchSubscription`).
- **One stream per handle**: `watch()` or `watchUpdates()`, as upstream asks for one receive loop each. A second stream on the same handle errors with a `StateError`, even after the first has ended.
- **You own the handles** (`subscribeX`, `openChatListWindow`, `openConversationWindow`): `dispose()` each when you're done, after any `watch()` stream on it has finished. Otherwise the upstream subscription stays registered until the garbage collector finalises the handle.
- **`cancel()` is final**: it ends the handle's receives for good, and a stream listener's `cancel()` calls it. Upstream's Swift cancellation adapters only cancel the waiting task and leave the subscription open.
- **Prepared screens first**: API-GUIDE.md marks the raw `subscribeChats`, `subscribeMessages`, `messages` and `chatList` calls "Lower-level". Use them for custom clients only.
- **Errors**: failures are `MarmotKitError`, one sealed exception with a case per upstream variant.
- **`inboxRelays` is required** on `login`, `loginExternalSigner` and the `createIdentity` calls. Pass `const []` for upstream's default: upstream's empty-list default doesn't carry over to Dart (`api/surface.txt` lists it under `defaults-not-carried`).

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

[THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md) lists the licences of the Rust crates in the native binaries; if your app shows licences, add them with `LicenseRegistry.addLicense`.
