use std::sync::Arc;
use std::time::Duration;

use flutter_rust_bridge::{DartFnFuture, frb};
use futures::future::{Either, select};
use upstream::MarmotKitError as UpError;

use super::generated::types::MarmotKitError;
use super::runtime::owner_alive;

/// Block the calling upstream thread until Dart answers. No deadline (a biometric or signer
/// prompt takes as long as the user does); gives up only once the isolate that built the
/// callback has died, checked once a second.
fn wait_while_owner_alive<T>(future: DartFnFuture<T>, owner_port: i64) -> Result<T, String> {
    let owner_gone = async move {
        while owner_alive(owner_port) {
            futures_timer::Delay::new(Duration::from_secs(1)).await;
        }
    };
    futures::executor::block_on(async move {
        match select(future, Box::pin(owner_gone)).await {
            Either::Left((value, _)) => Ok(value),
            Either::Right(_) => Err("the Dart isolate that built this callback has exited".into()),
        }
    })
}

/// Dart answers every callback with this, so a Dart throw becomes data, not a lost future.
/// `Err` carries a `MarmotKitError` the host threw; `Failed` carries the text of anything else.
pub enum CallbackResult {
    Bool(bool),
    Text(String),
    Unit,
    Err { error: MarmotKitError },
    Failed { message: String },
}

/// The answer as upstream's trait expects it: `Err` goes to upstream unchanged, `Failed` becomes
/// `failed(message)`, and any other answer is the wrong kind for the call.
fn answer<T>(
    r: CallbackResult,
    failed: fn(String) -> UpError,
    take: fn(CallbackResult) -> Option<T>,
) -> Result<T, UpError> {
    match r {
        CallbackResult::Err { error } => Err(error.into()),
        CallbackResult::Failed { message } => Err(failed(message)),
        other => {
            take(other).ok_or_else(|| failed("callback answered the wrong kind of value".into()))
        }
    }
}

fn as_bool(r: CallbackResult) -> Option<bool> {
    match r {
        CallbackResult::Bool(v) => Some(v),
        _ => None,
    }
}

fn as_text(r: CallbackResult) -> Option<String> {
    match r {
        CallbackResult::Text(v) => Some(v),
        _ => None,
    }
}

fn as_unit(r: CallbackResult) -> Option<()> {
    matches!(r, CallbackResult::Unit).then_some(())
}

type Cb0 = Arc<dyn Fn() -> DartFnFuture<CallbackResult> + Send + Sync>;
type Cb1 = Arc<dyn Fn(String) -> DartFnFuture<CallbackResult> + Send + Sync>;
type Cb2 = Arc<dyn Fn(String, String) -> DartFnFuture<CallbackResult> + Send + Sync>;
type Cb3 = Arc<dyn Fn(String, String, String) -> DartFnFuture<CallbackResult> + Send + Sync>;

/// A Dart [SecretStore] as upstream's `SecretStore`. Cloning shares the same Dart callbacks.
#[frb(
    opaque,
    dart_code = "  /// Wraps [store] for `MarmotOptions.secretStore` and the `Marmot` constructors. Pass the same\n  /// handle to every open.\n  static DartSecretStore of(SecretStore store) => secretStoreHandle(store);"
)]
#[derive(Clone)]
pub struct DartSecretStore {
    has_label: Cb1,
    has_account: Cb1,
    write: Cb3,
    load: Cb2,
    remove: Cb2,
    owner_port: i64,
}

#[frb(sync)]
pub fn dart_secret_store_new(
    has_secret_for_label: impl Fn(String) -> DartFnFuture<CallbackResult> + Send + Sync + 'static,
    has_secret_for_account_id: impl Fn(String) -> DartFnFuture<CallbackResult> + Send + Sync + 'static,
    write_secret: impl Fn(String, String, String) -> DartFnFuture<CallbackResult>
    + Send
    + Sync
    + 'static,
    load_secret: impl Fn(String, String) -> DartFnFuture<CallbackResult> + Send + Sync + 'static,
    remove_secret: impl Fn(String, String) -> DartFnFuture<CallbackResult> + Send + Sync + 'static,
    owner_port: i64,
) -> DartSecretStore {
    DartSecretStore {
        has_label: Arc::new(has_secret_for_label),
        has_account: Arc::new(has_secret_for_account_id),
        write: Arc::new(write_secret),
        load: Arc::new(load_secret),
        remove: Arc::new(remove_secret),
        owner_port,
    }
}

fn keystore(details: String) -> UpError {
    UpError::KeystoreUnavailable { details }
}

/// A store failure, or the owner's death, is an unavailable keystore.
fn stored<T>(
    r: Result<CallbackResult, String>,
    take: fn(CallbackResult) -> Option<T>,
) -> Result<T, UpError> {
    answer(r.map_err(keystore)?, keystore, take)
}

impl upstream::SecretStore for DartSecretStore {
    fn has_secret_for_label(&self, label: String) -> Result<bool, UpError> {
        let r = wait_while_owner_alive((self.has_label)(label), self.owner_port);
        stored(r, as_bool)
    }
    fn has_secret_for_account_id(&self, account_id_hex: String) -> Result<bool, UpError> {
        let r = wait_while_owner_alive((self.has_account)(account_id_hex), self.owner_port);
        stored(r, as_bool)
    }
    fn write_secret(
        &self,
        label: String,
        account_id_hex: String,
        secret_key_hex: String,
    ) -> Result<(), UpError> {
        let r = wait_while_owner_alive(
            (self.write)(label, account_id_hex, secret_key_hex),
            self.owner_port,
        );
        stored(r, as_unit)
    }
    fn load_secret(&self, label: String, account_id_hex: String) -> Result<String, UpError> {
        let r = wait_while_owner_alive((self.load)(label, account_id_hex), self.owner_port);
        stored(r, as_text)
    }
    fn remove_secret(&self, label: String, account_id_hex: String) -> Result<(), UpError> {
        let r = wait_while_owner_alive((self.remove)(label, account_id_hex), self.owner_port);
        stored(r, as_unit)
    }
}

/// A Dart [ExternalAccountSignerFfi] as upstream's `ExternalAccountSignerFfi`. Cloning shares the
/// same Dart callbacks.
#[frb(
    opaque,
    dart_code = "  /// Wraps [signer] for `loginExternalSigner`, `registerExternalSigner` and\n  /// `beginExternalSignerOnboarding`. Pass the same handle to every call.\n  static DartExternalAccountSigner of(ExternalAccountSignerFfi signer) => externalSignerHandle(signer);"
)]
#[derive(Clone)]
pub struct DartExternalAccountSigner {
    public_key: Cb0,
    sign_event: Cb1,
    nip04_encrypt: Cb2,
    nip04_decrypt: Cb2,
    nip44_encrypt: Cb2,
    nip44_decrypt: Cb2,
    owner_port: i64,
}

#[frb(sync)]
pub fn dart_external_account_signer_new(
    public_key: impl Fn() -> DartFnFuture<CallbackResult> + Send + Sync + 'static,
    sign_event: impl Fn(String) -> DartFnFuture<CallbackResult> + Send + Sync + 'static,
    nip04_encrypt: impl Fn(String, String) -> DartFnFuture<CallbackResult> + Send + Sync + 'static,
    nip04_decrypt: impl Fn(String, String) -> DartFnFuture<CallbackResult> + Send + Sync + 'static,
    nip44_encrypt: impl Fn(String, String) -> DartFnFuture<CallbackResult> + Send + Sync + 'static,
    nip44_decrypt: impl Fn(String, String) -> DartFnFuture<CallbackResult> + Send + Sync + 'static,
    owner_port: i64,
) -> DartExternalAccountSigner {
    DartExternalAccountSigner {
        public_key: Arc::new(public_key),
        sign_event: Arc::new(sign_event),
        nip04_encrypt: Arc::new(nip04_encrypt),
        nip04_decrypt: Arc::new(nip04_decrypt),
        nip44_encrypt: Arc::new(nip44_encrypt),
        nip44_decrypt: Arc::new(nip44_decrypt),
        owner_port,
    }
}

fn runtime(details: String) -> UpError {
    UpError::Runtime { details }
}

/// A signer failure is a runtime error; the owner's death leaves the account without its signer.
fn signed(r: Result<CallbackResult, String>) -> Result<String, UpError> {
    // Upstream's trait methods carry no account, so there is nothing to name here.
    let r = r.map_err(|_| UpError::ExternalSignerUnavailable {
        account: String::new(),
    })?;
    answer(r, runtime, as_text)
}

impl upstream::ExternalAccountSignerFfi for DartExternalAccountSigner {
    fn public_key(&self) -> Result<String, UpError> {
        signed(wait_while_owner_alive((self.public_key)(), self.owner_port))
    }
    fn sign_event(&self, unsigned_event_json: String) -> Result<String, UpError> {
        signed(wait_while_owner_alive(
            (self.sign_event)(unsigned_event_json),
            self.owner_port,
        ))
    }
    fn nip04_encrypt(&self, public_key: String, content: String) -> Result<String, UpError> {
        signed(wait_while_owner_alive(
            (self.nip04_encrypt)(public_key, content),
            self.owner_port,
        ))
    }
    fn nip04_decrypt(
        &self,
        public_key: String,
        encrypted_content: String,
    ) -> Result<String, UpError> {
        signed(wait_while_owner_alive(
            (self.nip04_decrypt)(public_key, encrypted_content),
            self.owner_port,
        ))
    }
    fn nip44_encrypt(&self, public_key: String, content: String) -> Result<String, UpError> {
        signed(wait_while_owner_alive(
            (self.nip44_encrypt)(public_key, content),
            self.owner_port,
        ))
    }
    fn nip44_decrypt(&self, public_key: String, payload: String) -> Result<String, UpError> {
        signed(wait_while_owner_alive(
            (self.nip44_decrypt)(public_key, payload),
            self.owner_port,
        ))
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    // No Dart VM here, so every port reads as dead.
    #[test]
    fn answer_wins_and_dead_owner_ends_the_wait() {
        assert_eq!(wait_while_owner_alive(Box::pin(async { 7 }), 0), Ok(7));
        assert!(wait_while_owner_alive(Box::pin(futures::future::pending::<i32>()), 0).is_err());
    }

    #[test]
    fn host_error_passes_through_and_anything_else_fails() {
        let thrown = CallbackResult::Err {
            error: MarmotKitError::SecretNotFound {
                details: "x".into(),
            },
        };
        assert!(matches!(
            stored(Ok(thrown), as_text),
            Err(UpError::SecretNotFound { details }) if details == "x"
        ));
        let failed = CallbackResult::Failed {
            message: "boom".into(),
        };
        assert!(matches!(
            stored(Ok(failed), as_text),
            Err(UpError::KeystoreUnavailable { details }) if details == "boom"
        ));
        assert!(matches!(
            stored(Ok(CallbackResult::Text("t".into())), as_unit),
            Err(UpError::KeystoreUnavailable { .. })
        ));
        let failed = CallbackResult::Failed {
            message: "no".into(),
        };
        assert!(matches!(
            signed(Ok(failed)),
            Err(UpError::Runtime { details }) if details == "no"
        ));
        assert!(matches!(
            signed(Err("gone".into())),
            Err(UpError::ExternalSignerUnavailable { .. })
        ));
    }
}
