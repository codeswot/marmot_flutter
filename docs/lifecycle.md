# App lifecycle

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
  marmot = await Marmot.newWithConfiguration(
    rootPath: root,
    relayUrls: relays,
    options: options,
  );
  await marmot.setRuntimeBackupBackgroundConditions(
    wifi: onWifi,
    charging: charging,
  );
  await marmot.start();
  // Then open your windows and subscriptions again, on the new instance.
}
```

- Every handle from the old instance is dead after the close, and reads on it fail.
- Don't let a reopen start before the close has finished. `example/lib/main.dart` chains them.
- Every `Marmot` constructor survives a Flutter hot restart: an instance left by the old isolate is shut down and replaced with your arguments.
- An open waits up to 10 seconds for another instance of the same root in this process to close, for example when Android starts a new engine while the old one is still closing it. An instance that stays open, or a root held by another process, fails the open with `RuntimeBusy`.
- On desktop, keep the runtime open while the app runs and close it when the window closes (`onExitRequested`).

## Connectivity and backups

- `notifyConnectivityRestored()` after the device gets a usable connection back, for example from `connectivity_plus`'s `onConnectivityChanged`. It cuts short the retry backoff of queued outbound work ([API-GUIDE.md](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/API-GUIDE.md#L1831-L1835)).
- `setRuntimeBackupBackgroundConditions(wifi:, charging:)` once per runtime, before `start()`, and again on every change (`connectivity_plus`, `battery_plus`). Background backups run only on Wi-Fi while charging, and a new runtime starts with both off, so call it again after every reopen ([upstream README](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L2106-L2109)).
