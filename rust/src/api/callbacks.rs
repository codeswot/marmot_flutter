use std::sync::Arc;
use std::time::Duration;

use flutter_rust_bridge::{DartFnFuture, frb};
use futures::future::{Either, select};
use upstream::MarmotKitError as UpError;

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

/// Dart answers every callback with this, so a Dart exception becomes data, not a lost future.
pub enum CallbackResult {
    Ok { value: String },
    Missing,
    Failed { message: String },
}

type Cb1 = Arc<dyn Fn(String) -> DartFnFuture<CallbackResult> + Send + Sync>;
type Cb2 = Arc<dyn Fn(String, String) -> DartFnFuture<CallbackResult> + Send + Sync>;
type Cb3 = Arc<dyn Fn(String, String, String) -> DartFnFuture<CallbackResult> + Send + Sync>;
type Cb0 = Arc<dyn Fn() -> DartFnFuture<CallbackResult> + Send + Sync>;

#[frb(opaque)]
pub struct DartSecretStore {
    has_label: Cb1,
    has_account: Cb1,
    write: Cb3,
    load: Cb2,
    remove: Cb2,
    owner_port: i64,
}

impl DartSecretStore {
    pub fn new(
        has_secret_for_label: impl Fn(String) -> DartFnFuture<CallbackResult> + Send + Sync + 'static,
        has_secret_for_account_id: impl Fn(String) -> DartFnFuture<CallbackResult>
        + Send
        + Sync
        + 'static,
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
}

fn keystore(details: String) -> UpError {
    UpError::KeystoreUnavailable { details }
}

fn store_value(r: Result<CallbackResult, String>) -> Result<Option<String>, UpError> {
    match r.map_err(keystore)? {
        CallbackResult::Ok { value } => Ok(Some(value)),
        CallbackResult::Missing => Ok(None),
        CallbackResult::Failed { message } => Err(keystore(message)),
    }
}

/// Only an explicit answer counts; a missing or odd answer is an unavailable keystore.
fn store_bool(r: Result<CallbackResult, String>) -> Result<bool, UpError> {
    match store_value(r)?.as_deref() {
        Some("true") => Ok(true),
        Some("false") => Ok(false),
        other => Err(keystore(format!(
            "secret store answered {other:?} where true or false was expected"
        ))),
    }
}

/// A write or remove must be answered with `Ok`; `Missing` is never success.
fn store_done(r: Result<CallbackResult, String>) -> Result<(), UpError> {
    store_value(r)?
        .map(|_| ())
        .ok_or_else(|| keystore("secret store did not confirm the write or remove".into()))
}

impl upstream::SecretStore for DartSecretStore {
    fn has_secret_for_label(&self, label: String) -> Result<bool, UpError> {
        store_bool(wait_while_owner_alive(
            (self.has_label)(label),
            self.owner_port,
        ))
    }
    fn has_secret_for_account_id(&self, account_id_hex: String) -> Result<bool, UpError> {
        store_bool(wait_while_owner_alive(
            (self.has_account)(account_id_hex),
            self.owner_port,
        ))
    }
    fn write_secret(
        &self,
        label: String,
        account_id_hex: String,
        secret_key_hex: String,
    ) -> Result<(), UpError> {
        store_done(wait_while_owner_alive(
            (self.write)(label, account_id_hex, secret_key_hex),
            self.owner_port,
        ))
    }
    fn load_secret(&self, label: String, account_id_hex: String) -> Result<String, UpError> {
        store_value(wait_while_owner_alive(
            (self.load)(label, account_id_hex),
            self.owner_port,
        ))?
        .ok_or_else(|| UpError::SecretNotFound {
            details: "no secret for account".into(),
        })
    }
    fn remove_secret(&self, label: String, account_id_hex: String) -> Result<(), UpError> {
        store_done(wait_while_owner_alive(
            (self.remove)(label, account_id_hex),
            self.owner_port,
        ))
    }
}

#[frb(opaque)]
pub struct DartExternalAccountSigner {
    public_key: Cb0,
    sign_event: Cb1,
    nip04_encrypt: Cb2,
    nip04_decrypt: Cb2,
    nip44_encrypt: Cb2,
    nip44_decrypt: Cb2,
    owner_port: i64,
}

impl DartExternalAccountSigner {
    pub fn new(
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
}

fn signer_value(r: Result<CallbackResult, String>) -> Result<String, UpError> {
    match r {
        Ok(CallbackResult::Ok { value }) => Ok(value),
        Ok(CallbackResult::Missing) => Err(UpError::ExternalSignerRejected),
        Ok(CallbackResult::Failed { message }) => Err(UpError::Runtime { details: message }),
        // Upstream's trait methods carry no account, so there is nothing to name here.
        Err(_) => Err(UpError::ExternalSignerUnavailable {
            account: String::new(),
        }),
    }
}

impl upstream::ExternalAccountSignerFfi for DartExternalAccountSigner {
    fn public_key(&self) -> Result<String, UpError> {
        signer_value(wait_while_owner_alive((self.public_key)(), self.owner_port))
    }
    fn sign_event(&self, unsigned_event_json: String) -> Result<String, UpError> {
        signer_value(wait_while_owner_alive(
            (self.sign_event)(unsigned_event_json),
            self.owner_port,
        ))
    }
    fn nip04_encrypt(&self, public_key: String, content: String) -> Result<String, UpError> {
        signer_value(wait_while_owner_alive(
            (self.nip04_encrypt)(public_key, content),
            self.owner_port,
        ))
    }
    fn nip04_decrypt(
        &self,
        public_key: String,
        encrypted_content: String,
    ) -> Result<String, UpError> {
        signer_value(wait_while_owner_alive(
            (self.nip04_decrypt)(public_key, encrypted_content),
            self.owner_port,
        ))
    }
    fn nip44_encrypt(&self, public_key: String, content: String) -> Result<String, UpError> {
        signer_value(wait_while_owner_alive(
            (self.nip44_encrypt)(public_key, content),
            self.owner_port,
        ))
    }
    fn nip44_decrypt(&self, public_key: String, payload: String) -> Result<String, UpError> {
        signer_value(wait_while_owner_alive(
            (self.nip44_decrypt)(public_key, payload),
            self.owner_port,
        ))
    }
}

#[cfg(test)]
mod tests {
    use super::wait_while_owner_alive;

    // No Dart VM here, so every port reads as dead.
    #[test]
    fn answer_wins_and_dead_owner_ends_the_wait() {
        assert_eq!(wait_while_owner_alive(Box::pin(async { 7 }), 0), Ok(7));
        assert!(wait_while_owner_alive(Box::pin(futures::future::pending::<i32>()), 0).is_err());
    }
}
