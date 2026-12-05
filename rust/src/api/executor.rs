//! Where generated code polls upstream's async exports.
//!
//! frb polls async exports on its own Tokio runtime. Upstream's `tokio_runtime::handle()` takes
//! the caller's runtime when one is entered, so polling there would move MDK onto frb's runtime.
//! Kotlin and Swift poll upstream's futures from threads with no Tokio runtime, and so does this
//! pool: upstream then uses its own `marmotkit-rt` runtime, and its `spawn_export`,
//! `poll_on_caller` and `spawn_detached_export` apply unchanged. The frb task only awaits the
//! returned handle; dropping that handle drops upstream's future here, which aborts upstream's
//! task, as a cancelled Kotlin coroutine does.
//!
//! Constructors, upstream-sync methods and free functions stay on frb's thread pool, which has no
//! Tokio runtime either.

use std::future::Future;
use std::sync::LazyLock;

use futures::executor::ThreadPool;
use futures::future::RemoteHandle;
use futures::task::SpawnExt;

static POOL: LazyLock<ThreadPool> = LazyLock::new(|| {
    ThreadPool::builder()
        .name_prefix("marmot-flutter-poll-")
        .create()
        .expect("cannot start the upstream poll threads")
});

/// Polls `future` on a thread with no Tokio runtime entered. Dropping the handle drops `future`.
pub(crate) fn run<F>(future: F) -> RemoteHandle<F::Output>
where
    F: Future + Send + 'static,
    F::Output: Send + 'static,
{
    POOL.spawn_with_handle(future)
        .expect("ThreadPool::spawn never fails")
}

#[cfg(test)]
mod tests {
    use super::run;
    use std::sync::Arc;
    use std::sync::atomic::{AtomicBool, Ordering};
    use std::time::{Duration, Instant};

    fn wait_until(flag: &AtomicBool) -> bool {
        let start = Instant::now();
        while !flag.load(Ordering::SeqCst) {
            if start.elapsed() > Duration::from_secs(2) {
                return false;
            }
            std::thread::sleep(Duration::from_millis(5));
        }
        true
    }

    #[test]
    fn polls_without_a_tokio_runtime_even_from_inside_one() {
        // Like an frb async export: the caller is a Tokio worker.
        let caller = tokio::runtime::Builder::new_current_thread()
            .build()
            .unwrap();
        let (caller_has_rt, polled_has_rt) = caller.block_on(async {
            let polled = run(async { tokio::runtime::Handle::try_current().is_ok() }).await;
            (tokio::runtime::Handle::try_current().is_ok(), polled)
        });
        assert!(caller_has_rt);
        assert!(
            !polled_has_rt,
            "upstream would see a caller runtime and not use its own"
        );
    }

    #[test]
    fn frb_thread_pool_has_no_tokio_runtime() {
        use flutter_rust_bridge::BaseThreadPool;
        let (tx, rx) = std::sync::mpsc::channel();
        crate::frb_generated::FLUTTER_RUST_BRIDGE_HANDLER
            .thread_pool()
            .execute(move || {
                tx.send(tokio::runtime::Handle::try_current().is_ok())
                    .unwrap()
            });
        assert!(
            !rx.recv_timeout(Duration::from_secs(2)).unwrap(),
            "constructors would not use upstream's runtime"
        );
    }

    #[test]
    fn dropping_the_handle_drops_the_pending_future() {
        struct SetOnDrop(Arc<AtomicBool>);
        impl Drop for SetOnDrop {
            fn drop(&mut self) {
                self.0.store(true, Ordering::SeqCst);
            }
        }
        let (started, dropped) = (
            Arc::new(AtomicBool::new(false)),
            Arc::new(AtomicBool::new(false)),
        );
        let (s, d) = (started.clone(), dropped.clone());
        let handle = run(async move {
            let _guard = SetOnDrop(d);
            s.store(true, Ordering::SeqCst);
            std::future::pending::<()>().await
        });
        assert!(wait_until(&started));
        drop(handle);
        assert!(
            wait_until(&dropped),
            "pending future kept running after its caller went away"
        );
    }

    #[test]
    fn upstream_exports_complete_through_the_helper_from_a_tokio_caller() {
        let root = std::env::temp_dir().join(format!("marmot_exec_{}", std::process::id()));
        let options = upstream::MarmotOptions {
            relay_policy: Some(upstream::RelayPolicyFfi::AllowLoopback),
            cursor_persistence: None,
            client_name: None,
            device_platform: None,
            secret_store: None,
            attachment_acquisition_mode: None,
            disable_public_avatar_acquisition: false,
            moderation_report_config: None,
            deployment: upstream::marmot_deployment_neutral(),
        };
        let m = upstream::Marmot::new_with_configuration(
            root.to_string_lossy().into(),
            vec![],
            options,
        )
        .unwrap();
        let caller = tokio::runtime::Builder::new_current_thread()
            .build()
            .unwrap();
        caller.block_on(async {
            let m2 = m.clone();
            run(async move { m2.__ffi_start().await }).await.unwrap();
            run(async move { m.__ffi_shutdown_and_close().await })
                .await
                .unwrap();
        });
        let _ = std::fs::remove_dir_all(root);
    }
}
