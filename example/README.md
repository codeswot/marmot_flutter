# marmot_flutter_example

A two-account chat on `marmot_flutter`: create an identity or log in with an nsec, create a group, accept the invite on the other account, then send text, images and reactions. Both accounts live in one app, so one device shows both sides of the conversation. Start with [`lib/main.dart`](lib/main.dart) (opening `Marmot`) and [`lib/chats_page.dart`](lib/chats_page.dart) (groups and invites).

## Run it

```sh
export ODIN=/path/to/odin
flutter run
```

[`cargokit_options.yaml`](cargokit_options.yaml) sets `use_precompiled_binaries: false`, so the example always builds the Rust library from source; that needs the prerequisites in [Building from source](../docs/building-from-source.md), `ODIN` included. The app talks to `wss://relay.us.whitenoise.chat` unless you pass `--dart-define=MARMOT_RELAY=<url>`.

On iOS and macOS with Swift Package Manager on, `cargokit_options.yaml` doesn't apply: the example links `MarmotFlutterRust.xcframework`, and the published one fails `RustLib.init` once your Rust differs. Run `just xcframework` from the repo root first and again after each Rust change, and `flutter clean` after adding or removing the local copy (SwiftPM caches the manifest). Or turn it off with `flutter config --no-enable-swift-package-manager`. The integration tests below need the same on macOS.

## Integration tests

Each starts a local relay (`tool/test-relay`) and passes its URL in `MARMOT_TEST_RELAY`. Run them from the repo root:

- [`integration_test/open_test.dart`](integration_test/open_test.dart): opens `Marmot` and creates an identity on a device. `just e2e-apple [DEVICE]` (macOS by default, or an iOS simulator or Android device id).
- [`integration_test/messaging_test.dart`](integration_test/messaging_test.dart): two accounts create a group and message each other. `just e2e` (macOS).
- [`integration_test/app_test.dart`](integration_test/app_test.dart): drives this app's UI with two accounts; the relay also goes in as `MARMOT_RELAY`. `just e2e-app` (macOS).
