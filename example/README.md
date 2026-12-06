# marmot_flutter_example

A chat app on `marmot_flutter`: create an identity or log in with an nsec, create a group, accept the invite on the other account, then send text, images, replies and reactions. Several accounts live in one app, so one device shows both sides of a conversation. The account button at the top right switches between them (on desktop, the rail on the left), and the app opens on the account it last showed.

Each account shows its profile name and picture when it has one; Edit profile publishes them. Share npub shows the account's npub as a QR code, and New group scans one with the camera on Android, iOS and macOS.

On the public relay, new groups use public Blossom servers (the ones `marmotDeploymentWhiteNoise()` lists) for images, group pictures and profile pictures. The deployment stays neutral otherwise, keychain service included. A local relay gets none of them. A sent image carries its size and a thumbhash ([`lib/preview.dart`](lib/preview.dart)), so the receiver shows a blurred preview of the right shape until it downloads.

Start with [`lib/main.dart`](lib/main.dart) (opening `Marmot`), [`lib/accounts_page.dart`](lib/accounts_page.dart) (accounts and profiles), [`lib/chats_page.dart`](lib/chats_page.dart) (groups and invites) and [`lib/ui.dart`](lib/ui.dart) (avatars).

## Run it

```sh
flutter run
```

The build downloads the signed precompiled library, so no Rust toolchain is needed. After changing anything under `rust/`, the crate hash has no published binary and the build compiles from source instead; that needs the prerequisites in [Building from source](../docs/building-from-source.md), `ODIN` included. The app talks to `wss://relay.us.whitenoise.chat` unless you pass `--dart-define=MARMOT_RELAY=<url>`.

On iOS and macOS with Swift Package Manager on, the example links `MarmotFlutterRust.xcframework`, and the published one fails `RustLib.init` once your Rust differs. After a Rust change, run `just xcframework` from the repo root and again after each further change, and `flutter clean` after adding or removing the local copy (SwiftPM caches the manifest). Or turn it off with `flutter config --no-enable-swift-package-manager`. The integration tests below need the same on macOS.

### macOS keychain prompt

A debug build is signed ad hoc, so macOS sees each rebuild as a new app and asks for your login password again, even after Always Allow. Sign it with your Apple Development certificate instead: create `macos/Runner/Configs/Signing.xcconfig` (gitignored) with

```shell
DEVELOPMENT_TEAM = <your team id>
CODE_SIGN_STYLE = Manual
CODE_SIGN_IDENTITY = Apple Development
```

and Always Allow then holds across rebuilds.

## Integration tests

Each starts a local relay (`tool/test-relay`) and passes its URL in `MARMOT_TEST_RELAY`. Run them from the repo root:

- [`integration_test/open_test.dart`](integration_test/open_test.dart): opens `Marmot` and creates an identity on a device. `just e2e-apple [DEVICE]` (macOS by default, or an iOS simulator or Android device id).
- [`integration_test/messaging_test.dart`](integration_test/messaging_test.dart): two accounts create a group and message each other. `just e2e` (macOS).
- [`integration_test/app_test.dart`](integration_test/app_test.dart): drives this app's UI with two accounts; the relay also goes in as `MARMOT_RELAY`. `just e2e-app` (macOS).
