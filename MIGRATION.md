# Migrating from 0.0.8 to 1.0.0

First, switch `marmot_dart: ^0.0.x` to `marmot_flutter: ^1.0.0` in `pubspec.yaml` and change every `package:marmot_dart/marmot_dart.dart` import to `package:marmot_flutter/marmot_flutter.dart`. 0.0.x was published as `marmot_dart`.

1.0.0 is a rewrite. The package no longer carries its own API; it exposes upstream's `marmot-uniffi` (pinned in `MARMOT_VERSION`) under upstream's names. The 0.0.x design, where your app fetched and fed Nostr events by hand, is gone: the runtime owns relays, welcomes, key packages and message processing, and you subscribe to results.

## Data does not carry over

0.0.x groups and databases are not readable by 1.0. Users start fresh: they re-import their nsec with `login` and rejoin groups by invitation. Delete the old database files.

## Staying on 0.0.8

```yaml
dependencies:
  marmot_dart: 0.0.8
```

`^0.0.8` is equivalent: for 0.0.x, pub treats it as `>=0.0.8 <0.0.9`.

## Setup changes

- Call `await RustLib.init();` once before any other call.
- Open with `Marmot.newWithConfiguration(rootPath:, relayUrls:, options:)`, then `await marmot.start()`. Most methods take an `accountRef` (`AccountSummaryFfi.accountIdHex` from `login`) and the group as `groupIdHex`.
- Keys and databases are managed by the runtime through a secret store (the OS keychain by default). For your own, implement upstream's `SecretStore` and pass `MarmotOptions(secretStore: DartSecretStore.of(store))`; see [Secret stores and signers](docs/secret-stores.md).
- The runtime talks to relays; you no longer publish events or feed incoming events.

## Method mapping

`Marmot` (names below are methods on the 1.0 `Marmot` class unless noted).

| 0.0.8 | 1.0 |
| --- | --- |
| `Marmot.initKeyringStore()` | Removed: the runtime uses the OS keychain by default (`MarmotOptions.secretStore` to override). |
| `Marmot.memory(dbPath:)` | Removed: no in-memory mode. Use a temporary `rootPath` in tests. |
| `Marmot.sqlite(dbPath:, serviceId:, keyId:)` | `Marmot.newWithConfiguration(rootPath:, relayUrls:, options:)`. |
| `Marmot.sqliteWithKey(dbPath:, dbKey:)` | `Marmot.newWithConfiguration(...)` with a `MarmotOptions(secretStore:)`; the database key is managed by the runtime. |
| `Marmot.setLogLevel(level)` | Removed: no log-level control in the 1.0 API. |
| `dispose()` | `shutdownAndClose()`. |
| `createGroup(...)` | `createGroup(accountRef:, name:, memberRefs:)`. Members are `npub` or hex; the runtime fetches their key packages and delivers welcomes. `createGroupDetailed` gives per-member outcomes. |
| `processWelcome(...)` | Removed: the runtime processes welcomes from relays. |
| `getPendingWelcomes()` | Removed: pending invites arrive as chat-list rows; watch `openChatListWindow`. |
| `acceptWelcome(welcomeId)` | `acceptGroupInvite(accountRef:, groupIdHex:)`; `declineGroupInvite` to refuse. |
| `listGroups()` | `openChatListWindow(accountRef:, view:)` (prepared). `chatList` is the lower-level raw list. |
| `getGroup(groupId)` | `groupDetails(accountRef:, groupIdHex:)`. |
| `getMembers(groupId)` | `groupMembers(accountRef:, groupIdHex:)`, or `groupDetails` for enriched rows. |
| `addMember(...)`, `addMembers(...)` | `inviteMembers(accountRef:, groupIdHex:, memberRefs:)` (one commit; `inviteMembersDetailed` for outcomes). |
| `removeMember(...)`, `removeMembers(...)` | `removeMembers(accountRef:, groupIdHex:, memberRefs:)` (`removeMembersDetailed` for outcomes). |
| `clearPendingCommit(groupId)` | Removed: the runtime manages pending commits. `retryGroupConvergence` re-attempts publishing a stuck one; `groupPendingCommit` reads it. |
| `updateGroupMetadata(...)` | `updateGroupProfile(accountRef:, groupIdHex:, name:, description:)`. |
| `prepareGroupImage(...)` | Removed: `updateGroupImage` encrypts and uploads in one call. |
| `setGroupImage(...)` | `updateGroupImage(accountRef:, groupIdHex:, plaintext:, mediaType:)`. |
| `clearGroupImage(groupId)` | `clearGroupImage(accountRef:, groupIdHex:)`. |
| `decryptGroupImage(...)` | Removed: the runtime fetches avatars. Read them with `requestAvatarAssets` / `readAvatarAssets`. |
| `leaveGroup(groupId)` | `leaveGroup(accountRef:, groupIdHex:)`. |
| `deleteGroup(groupId)` | `deleteGroupLocal(accountRef:, groupIdHex:)` (local data, no MLS leave), or `forgetGroupLocal`. |
| `deleteMessagesForGroup(groupId)` | No direct equivalent. `deleteGroupLocal` removes the group's local data; `updateMessageRetention` sets disappearing messages. |
| `createKeyPackage(...)`, `createSignedKeyPackage(...)` | Removed: key packages are published automatically on login. `publishNewKeyPackage` or `rotateKeyPackage` forces a fresh one. |
| `sendMessage(rumorJson, groupId)` | `sendText(accountRef:, groupIdHex:, text:)`. |
| `sendStructured(...)` | `sendCustomEvent(accountRef:, groupIdHex:, kind:, tags:, content:)`. Kinds MDK owns are rejected. |
| `buildMediaRumor(...)` | Removed: `uploadMedia` builds, encrypts, uploads and sends. |
| `processIncoming(eventJson)`, `processIncomingWithKind(...)` | Removed: the runtime processes incoming events. Call `subscribeEvents()` and `watch()` the handle, and use the conversation window. |
| `getMessages(groupId, params)` | `openConversationWindow(accountRef:, groupIdHex:, mode:, timeoutMs:)` (prepared). `messages` is the lower-level raw read. |
| `getMessage(groupId, eventId)` | The conversation window; `openConversationWindow(mode: ConversationOpenModeFfi.message, messageIdHex:)` opens at a message. |
| `getLastMessage(groupId)` | The last-message preview on the chat-list row from `openChatListWindow`. |
| `encryptMedia(...)` | `uploadMedia(accountRef:, groupIdHex:, request:)`. |
| `decryptMedia(...)` | `downloadMedia(accountRef:, groupIdHex:, reference:)` for a one-shot fetch. Upstream prefers retained local access (`attachmentLocalAssets`, `readAttachmentAsset`) for received chat media. |

Top-level functions:

| 0.0.8 | 1.0 |
| --- | --- |
| `buildUnsignedRumor(...)` | Removed: the runtime builds events. |
| `signEvent(nsec, json)` | Removed: the runtime signs with the account's key (or your `ExternalAccountSignerFfi`, passed as `DartExternalAccountSigner.of(signer)`). |

`MarmotIdentity`:

| 0.0.8 | 1.0 |
| --- | --- |
| `generate()` | `createIdentity(defaultRelays:, bootstrapRelays:, inboxRelays:)` creates and stores a new account. `createIdentityWithInitialProfile` if you collect a name first. |
| `importFromNsec(nsec)` | `login(identity: nsec, defaultRelays:, bootstrapRelays:, inboxRelays:)`. |
| `validateNsec(nsec)` | Removed: `login` rejects an invalid key with a `MarmotKitError`. |
| `npubFromNsec(nsec)` | `login` returns an `AccountSummaryFfi`; `npub(accountIdHex:)` converts. `revealNsec(accountRef:)` shows the stored key for backup. |
| `pubkeyHexFromNpub(npub)` | `accountIdHex(reference:)` (hex, or null if invalid). `normalizeMemberRef(memberRef:)` returns hex and npub together. |

## Types

The 0.0.8 models (`MarmotGroup`, `MarmotMessage`, `PendingWelcome`, `MarmotError`, ...) are replaced by upstream's `...Ffi` types, for example `AppGroupRecordFfi`, `TimelinePageFfi`, `MarmotKitError`. Browse upstream's `API-REFERENCE.md` for the pinned tag (linked from the README).
