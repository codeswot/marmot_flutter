# Deployment, keychain service and runtime options

## Deployment

`MarmotOptions.deployment` holds the services your users rely on: recovery relays, discovery indexers, media and image servers, Open Ranking, the moderation label namespace, and the keychain service used when you pass no secret store ([upstream README](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L429-L437)). Start from a preset and change what differs:

- `marmotDeploymentNeutral()` has no services and the keychain service `org.marmot-protocol.mdk`. The quick start uses it. New groups are text-only until you add media servers.
- `marmotDeploymentWhiteNoise()` is White Noise's. White Noise apps use it. Don't ship another app on it unchanged: on macOS, Linux and Windows the OS keychain is per user, not per app, so two apps with the same `keychainService` read and write the same entries.

## Keychain service

Give your app its own keychain service. Records have `copyWith`:

```dart
final deployment = marmotDeploymentNeutral().copyWith(
  keychainService: 'com.example.my_app',
);
```

**Never change `keychainService` after release: secrets stored under the old name are stranded.** Switching presets changes it too. Pass the same deployment to every runtime you open, background ones included.

## Runtime options

`MarmotOptions` also takes a relay policy, cursor persistence, a secret store, an attachment mode and these ([upstream README](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L376)):

- `clientName`: your app's short name. Key packages you publish carry it. Pass it to every runtime you open, background ones included (upstream README lines [186-187](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L186-L187) and [413-414](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L413-L414)).
- `devicePlatform`: a short platform name such as `iOS`; `Platform.operatingSystem` works. With `clientName`, it fills this device's row on the account's Devices screen ([upstream README](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L1795)).

For your own secret store or an external signer, see [Secret stores and signers](secret-stores.md).
