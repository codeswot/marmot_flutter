## 1.1.0

On upstream's `marmot-uniffi` v0.21.0 ([integration notes](https://github.com/marmot-protocol/mdk/blob/v0.21.0/docs/integration/0.21.0.md)).

- **Storage:** the account database migrates on first open. Once 1.1.0 has opened it, 1.0.0 can't.
- New `Marmot.folderPendingSends(accountRef:)` (groups with queued or unpublished sends) and `Marmot.folderUnreadMentions(accountRef:)` (groups with an unread message that mentions the account). Both return group ids.
- `CreateGroupOptionsFfi` takes `initialAdmins`: founding members to make admins in the initial Welcome. The creator is always an admin. It defaults to none.
- Direct relay connections reject a hostname that resolves to a private, link-local or other non-public address. Loopback relays still need `RelayPolicyFfi.allowLoopbackRelaysAndBlobs`, as before.
- Upstream's recovery, relay fanout and timeline fixes, and faster group creation and storage reads.

## 1.0.0

Renamed to `marmot_flutter`; 0.0.x was published as `marmot_dart`. Update imports to `package:marmot_flutter/marmot_flutter.dart`.

Rewritten on upstream's `marmot-uniffi` v0.20.0 through flutter_rust_bridge 2.13.0. The whole upstream API is exposed under upstream's names in lowerCamelCase, and the runtime now owns relays, welcomes, key packages and message processing.

- **Breaking:** the 0.0.x API is replaced. [MIGRATION.md](MIGRATION.md) maps it method by method.
- **Breaking:** 0.0.x groups and databases don't carry over; users re-import their nsec. Stay on `marmot_dart: 0.0.8` (the old name) if you can't migrate yet.
- Open with upstream's `Marmot.newWithConfiguration(rootPath:, relayUrls:, options:)`; call `await RustLib.init()` first. Every `Marmot` constructor survives a hot restart: an instance whose isolate is gone is shut down and replaced. An open waits up to 10 seconds for a live one in the same process to close (Android can start a new engine while the old one is still closing), then answers `RuntimeBusy`.
- **Breaking:** every upstream `u64`/`i64` is a Dart `int` (was `BigInt`).
- Every upstream record has `copyWith`, and compares and hashes by value: `marmotDeploymentNeutral().copyWith(keychainService: 'com.example.app')`.
- Upstream's pure functions are synchronous: `marmotDeploymentNeutral()`, `marmotDeploymentWhiteNoise()`, `maxFileMediaCiphertextBytes()`, `parseMediaImetaTag(...)`, `verifyPublicNostrEventJson(...)`, and the `MediaFileTransferControlFfi()` and `EmojiSetInstallControlFfi()` constructors. Everything that can touch storage, the runtime or a callback stays `async`.
- Web builds of apps that import the package no longer compile; web isn't a supported platform.
- New `watch()` on every subscription, and `watchUpdates()` where upstream has `nextUpdate()` — a `Stream` over its receive loop, one stream per handle (`watch()` or `watchUpdates()`). Hold the handle from `subscribeX`, `watch()` it, `dispose()` it. `cancel()` ends the handle's receives for good.
- Keys live in the OS keychain by default (Secret Service on Linux), or in your own store: implement upstream's `SecretStore` and pass `DartSecretStore.of(store)`. External signers implement upstream's `ExternalAccountSignerFfi` and go in through `DartExternalAccountSigner.of(signer)`. One handle serves every open and every call.
- Minimums: Android API 26 (consuming app on AGP 9.0+, Gradle 9.1+, JDK 17), iOS 18.0, macOS 15.0, Flutter 3.47.8.
- The native library ships as signed precompiled binaries (iOS, macOS, Android, Linux, Windows). Builds prefer them, rustup or not, and download them gzip-compressed; they build from source only when no binary matches or the app sets `use_precompiled_binaries: false` in `cargokit_options.yaml`. See [Building from source](docs/building-from-source.md).
- Swift Package Manager support on iOS and macOS, with a prebuilt `MarmotFlutterRust.xcframework`; CocoaPods builds are unchanged. See [Platform setup](docs/platform-setup.md).
- Debug Android builds compile only the ABIs Flutter asks for; the x86 emulator ABIs are added only for Gradle-direct builds.
- Android and Linux precompiled binaries are stripped; their debug symbols are published alongside as `.so.debug` files ([Debugging native crashes](docs/debugging-native-crashes.md)).
- 64-bit Android links with 16 KB pages.
- Host callbacks have no timeout, as in upstream's Kotlin and Swift hosts. A `MarmotKitError` a callback throws reaches upstream as is (`secretNotFound` from `loadSecret` for a missing key, `externalSignerRejected()` for a user cancel); any other exception reaches it as its text.
- No native logger in any build (upstream installs none).
- Upstream's telemetry export, product analytics and app-performance features are compiled in and opt-in at runtime: no endpoint is built in, and nothing is sent until the app grants consent and supplies its own endpoint. The Apple privacy manifest is upstream's, with analytics declared.
- Windows is experimental (not an upstream target).
- New guides under `docs/` cover backups, lifecycle, deployment, secret stores, push limits and diagnostics consent; the README has a pre-release checklist.
- The example excludes its root from backups and closes the runtime on pause. It uses the neutral deployment whatever the relay, and sets `clientName` and `devicePlatform`.
- Android: the plugin ships a consumer R8 rule that keeps `io.crates.keyring.Keyring` and its companion, whose JNI symbol is bound by name.
- `LICENSE` carries upstream's MIT notice for the files copied or generated from marmot-protocol/mdk. New `THIRD_PARTY_LICENSES.md` lists the licences of the Rust crates in the native binaries.
- The Dart sources follow `dart format`; `just lint` checks it.
- New SECURITY.md (private vulnerability reports) and CONTRIBUTING.md.

## 0.0.8

- New `Marmot.setLogLevel(MarmotLogLevel)` — runtime control of native log verbosity. Default stays `Trace`; apps that don't want openmls per-KDF trace lines flooding the console (and slowing message processing) should lower it once at startup, e.g. `Marmot.setLogLevel(MarmotLogLevel.info)`.
- New `Marmot.processIncomingWithKind(eventJson)` — returns `MarmotProcessResult` with `kind` (`applicationMessage`, `commit`, `proposal`, `externalJoinProposal`, `unprocessable`, `previouslyFailed`), affected `groupId` when known, and the decoded message for application messages. Lets callers react per message type and refresh only the affected group.

## 0.0.7

- New `Marmot.addMembers(groupId, keyPackageJsons)` — batch add multiple members in a single network commit.
- New `Marmot.removeMembers(groupId, npubs)` — batch remove multiple members in a single network commit.
- New `Marmot.clearPendingCommit(groupId)` — clear MDK's pending commit lock to recover from interrupted operations.

## 0.0.6

- New `Marmot.getGroup(groupId)` — get a single group's metadata and state by its ID.

## 0.0.4

- Added `ensureNativeLibrary()` guards to `initKeyringStore`, `initMdk`, and `removeSession`. Prevents native library "not loaded" crashes when calling init functions before the FFI layer is ready.

## 0.0.3

- `buildUnsignedRumor` now uses named parameters with optional `contentType` for structured (JSON) payloads. The receiver's `MarmotMessage.payloadJson` is populated when a content-type tag is present.
- New `Marmot.sendStructured(npub, groupId, payload)` — one-call convenience for sending JSON messages.
- New `Marmot.getMessages(groupId, {params})` — paginated retrieval of stored messages from the encrypted local DB.
- New `Marmot.getMessage(groupId, eventIdHex)` — single message lookup by Nostr event ID.
- New `Marmot.getLastMessage(groupId)` — most recent message in a group.
- New `MessageListParams` model (limit, offset, sortByProcessedAt).
- New `Marmot.leaveGroup(groupId)` — remove self from a group via MLS. Returns commit event to publish.
- New `Marmot.deleteMessagesForGroup(groupId)` — delete all locally stored messages for a group. Group stays active.
- New `Marmot.deleteGroup(groupId)` — delete all local state for a group. Idempotent, local-only.
- New `MarmotGroup` fields: `lastMessageId`, `lastMessageAtSecs`, `lastMessageProcessedAtSecs` — updated automatically on every send/receive.
- Comprehensive test suite: 22 Rust tests (identity, key packages, groups, messages, media roundtrip) and 42 Dart model tests.
- Codebase cleanup: consolidated redundant wrapper files; `buildUnsignedRumor` and `signEvent` now top-level in `marmot.dart`.

## 0.0.2

- Bumped homepage and repository URLs.

## 0.0.1

Initial development release. Built on MDK `0.8` via flutter_rust_bridge `2.12`.

### Storage

Three backends via `StorageConfig`:

- `StorageConfig.memory` — in-memory storage (ephemeral, for testing)
- `StorageConfig.sqlite(dbPath, serviceId, keyId)` — keyring-managed encryption
- `StorageConfig.sqliteWithKey(dbPath, dbKey)` — host supplies 32-byte encryption key

Call `Marmot.initKeyringStore()` once before using `.sqlite`.

### Identity (`MarmotIdentity`)

- `generate()` — new Nostr keypair (nsec returned, host must persist)
- `importFromNsec(nsec)` — import existing keypair
- `validateNsec(nsec)` — check validity
- `npubFromNsec(nsec)` — derive npub
- `pubkeyHexFromNpub(npub)` — convert bech32 to hex

Pure functions — no MDK state needed. Keys held in memory only for current session.

### Key packages

- `Marmot.createKeyPackage(npub, relayUrls)` — mint MLS key package, return pieces
- `Marmot.createSignedKeyPackage(nsec, relayUrls)` — mint + sign a kind:30443 event
- `signEvent(nsec, unsignedEventJson)` — top-level pure function

### Groups

Full MLS group lifecycle on `Marmot` instance:

- `createGroup(creatorNpub, params)` — create group, return welcome rumors
- `processWelcome(wrapperEventId, welcomeRumorJson)` — parse incoming welcome
- `getPendingWelcomes()` — list unaccepted invites
- `acceptWelcome(welcomeId)` — join a group
- `listGroups()` — all groups for this identity
- `getMembers(groupId)` — member list
- `addMember(groupId, keyPackageEventJson)` — add member, return commit + welcome
- `removeMember(groupId, npub)` — remove member, return commit
- `updateGroupMetadata(groupId, {name, description, relayUrls, adminNpubs})` — edit MIP-01 metadata
- `Marmot.prepareGroupImage(imageData, mimeType)` — encrypt group image (static)
- `setGroupImage(groupId, {imageHash, imageKey, imageNonce, imageUploadKey})` — store image refs in metadata
- `clearGroupImage(groupId)` — remove group image
- `Marmot.decryptGroupImage({encryptedData, imageHash, imageKey, imageNonce})` — decrypt downloaded blob (static)

### Messages

- `buildUnsignedRumor(npub, content)` — build unsigned kind-9 rumor (top-level, pure)
- `sendMessage(unsignedRumorJson, groupId)` — encrypt rumor via MLS, return kind:445 event
- `buildMediaRumor({...})` — build media rumor with MIP-04 imeta tag
- `processIncoming(nostrEventJson)` — decrypt and apply incoming event

### Media (MIP-04)

- `encryptMedia(groupId, data, mimeType, filename)` — encrypt file for group
- `decryptMedia(groupId, encryptedData, mediaRef)` — decrypt downloaded blob

### Top-level exports

`buildUnsignedRumor`, `signEvent`, `MarmotIdentity`, plus models: `StorageConfig`, `NostrKeypair`, `KeyPackageEventData`, `CreateGroupParams`, `GroupCreateResult`, `MarmotGroup`, `MarmotMember`, `PendingWelcome`, `MemberChangeResult`, `GroupMetadataUpdate`, `GroupImagePrepared`, `MarmotMessage`, `MarmotMediaRef`, `EncryptedMediaOutput`, `MediaRefInput`, `MarmotError`
