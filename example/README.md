# marmot_flutter_example

A two-account chat on `marmot_flutter`: create an identity or log in with an nsec, create a group, accept the invite on the other account, then send text, images and reactions.

Run it with `flutter run` from this directory; it uses `wss://relay.us.whitenoise.chat` unless you pass `--dart-define=MARMOT_RELAY=<url>`. Source builds need `ODIN` set (see the main README). `just e2e-app` drives the UI against a local relay.
