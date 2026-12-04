//! Local Nostr relay for the Dart tests. First stdout line is `ws://127.0.0.1:<port>`;
//! serves until stdin closes.
use nostr_relay_builder::prelude::{LocalRelay, RelayBuilder};
use tokio::io::AsyncReadExt;

#[tokio::main]
async fn main() {
    let relay = LocalRelay::new(RelayBuilder::default());
    relay.run().await.expect("relay runs");
    println!("{}", relay.url().await);
    let _ = tokio::io::stdin().read_to_end(&mut Vec::new()).await;
}
