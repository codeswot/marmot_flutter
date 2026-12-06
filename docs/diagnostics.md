# Diagnostics and analytics (opt-in)

Like upstream's MarmotKit releases, this package compiles in `otlp-export`, `product-analytics-export` and `app-performance-telemetry`. Nothing is recorded or sent until the user consents. One "share usage and diagnostics" choice covers both exporters.

## Turning it on

In upstream's order ([usage-diagnostics.md](https://github.com/marmot-protocol/mdk/blob/v0.20.0/docs/marmot-architecture/usage-diagnostics.md#L13-L20)):

1. Before `start()`, and before you ask the user, supply both exporter configurations: `setRelayTelemetryRuntimeConfig` for OTLP (`RelayTelemetryRuntimeConfigFfi`, `RelayTelemetryResourceFfi`) and `setProductAnalyticsRuntimeConfig` for analytics (`ProductAnalyticsRuntimeConfigFfi`; its `registry` is your app's complete event registry).
2. Read `usageDiagnosticsSettings()` to render the choice. Show upstream's disclosure, your operator and the operator's retention policy. The disclosure isn't exported to Dart, so copy it (`USAGE_DIAGNOSTICS_DISCLOSURE` in `crates/marmot-observability/src/product_analytics/mod.rs`):

   > Optional usage and diagnostics helps the app operator understand feature use and reliability. Usage contains approved, bucketed activity and temporary session IDs, without message contents or account/group identifiers. Our Aptabase server receives your IP address, uses IP/user-agent information for daily activity grouping, and adds approximate country/region. Diagnostics includes a random installation identifier stable until you turn sharing off. Turning this off stops both pipelines; already transmitted data cannot be recalled. Audit logging is separate. Retention depends on the operator's verified deployment settings.

3. Call `setUsageDiagnosticsConsent(enabled: true)` only after the user explicitly says yes. Consent is the gate; `false` revokes both exporters. The deprecated `setRelayTelemetrySettings` can't grant it ([usage-diagnostics.md](https://github.com/marmot-protocol/mdk/blob/v0.20.0/docs/marmot-architecture/usage-diagnostics.md#L29-L31)).
4. Use separate Aptabase apps and keys for staging and production. Nothing falls back to the production key ([usage-diagnostics.md](https://github.com/marmot-protocol/mdk/blob/v0.20.0/docs/marmot-architecture/usage-diagnostics.md#L66-L71)).

Then record with `recordProductEvent`, `setProductAnalyticsActivity` and `flushProductAnalytics`, and read `usageDiagnosticsStatus()`. For performance, `recordHostPerformance` takes every host stage you can observe, and `setStartupDiagnosticsEnabled` turns on in-memory startup capture while you investigate ([upstream README](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/README.md#L264-L282)).

## Endpoint

Upstream's MarmotKit releases compile in an OTLP endpoint (`https://otlp.ipf.dev/v1/metrics`, from [`marmotkit-endpoints.env`](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/marmotkit-endpoints.env)). This package's binaries carry no endpoint, so supply your own.

## Apple privacy manifest

The bundled `PrivacyInfo.xcprivacy` is upstream's, rendered with product analytics on. It declares analytics and coarse location, since the capability ships. If your app never turns analytics on, check the manifest against your App Store privacy answers. It doesn't declare DiskSpace: SQLCipher calls `statfs`/`fstatfs`, and upstream hasn't settled the reason. Resolve that before App Store submission ([apple-privacy/README.md](https://github.com/marmot-protocol/mdk/blob/v0.20.0/crates/marmot-uniffi/apple-privacy/README.md#L145-L148), "White Noise adoption", step 4).
