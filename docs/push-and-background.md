# Push notifications and background processes

Full background support is a known gap.

- **iOS notification service extension.** An extension can't call this package: it's its own native process, with no Flutter engine. Link upstream's MarmotKit at `marmotkit-v0.20.0` (the tag in `MARMOT_VERSION`) into the extension, and keep the root in an App Group container that both the app and the extension open. In Dart, get the container with `path_provider_foundation`'s `getContainerPath(appGroupIdentifier:)`, and exclude the root there from backups too. The extension opens with a frozen cursor, so it doesn't advance the app's relay cursor, then calls `collectNotificationsAfterWake` with the `apnsNse` source.
- **Android FCM.** A `firebase_messaging` background handler runs in a second isolate of the same process. While the UI isolate holds the root, opening it there fails with `RuntimeBusy`, and the other way round. Handle the wake in the isolate that holds `Marmot`: `collectNotificationsAfterWake` with `NotificationWakeSourceFfi.fcmDataMessage`.
- Ship the same version in every process that opens the root ([upstream README](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L1730-L1733)). An older extension can't read an account that uses device groups, and database migrations only go forward.
