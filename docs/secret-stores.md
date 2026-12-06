# Secret stores and external signers

The default secret store is the OS keychain, under your deployment's `keychainService` (see [Configuration](configuration.md#keychain-service)).

- To keep keys somewhere else, implement upstream's `SecretStore` and pass `MarmotOptions(secretStore: DartSecretStore.of(store))`. `loadSecret` throws `MarmotKitError.secretNotFound(details: ...)` when the account has no key.
- For an external signer (Amber, NIP-55), implement `ExternalAccountSignerFfi` and pass `DartExternalAccountSigner.of(signer)` to `loginExternalSigner`.
- Wrap once and pass the same handle to every open and every call, as upstream's hosts do.

## How calls behave

- Upstream calls your store and signer on its own runtime, and each call waits as long as it takes, so a biometric or Amber prompt can stay open. Calls can overlap, and one store handle can serve several roots at once.
- A `MarmotKitError` you throw reaches upstream as is: a signer throws `MarmotKitError.externalSignerRejected()` when the user cancels, a locked store throws `MarmotKitError.keystoreUnavailable(details: ...)`.
- Any other exception reaches it as its text (`'$e'`), as `KeystoreUnavailable` from a store and `Runtime` from a signer. The error your call then fails with is upstream's pick, with that text inside.
- A store or signer call ends early only if the isolate that built it has died (hot restart, exited isolate).
