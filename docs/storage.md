# Storage location and backups

Keep the Marmot root out of iCloud, Time Machine and Android auto-backup. Attachments are encrypted with device-bound keys, so a restored copy can't be read, and each account's `handoff/` folder holds plaintext copies lent to OS surfaces ([upstream README](https://github.com/marmot-protocol/mdk/blob/v0.21.0/crates/marmot-uniffi/README.md#L481-L484), [ATTACHMENT-ACCESS.md](https://github.com/marmot-protocol/mdk/blob/v0.21.0/crates/marmot-uniffi/ATTACHMENT-ACCESS.md#L114-L118)). The plugin doesn't do it for you. The example app does; copy from it.

## iOS and macOS

Create the root and set `isExcludedFromBackup` on it before Dart runs: in `application(_:didFinishLaunchingWithOptions:)` on iOS, `applicationWillFinishLaunching(_:)` on macOS. For a root at `getApplicationSupportDirectory()` + `/marmot`:

```swift
var root = try FileManager.default.url(
  for: .applicationSupportDirectory, in: .userDomainMask, appropriateFor: nil, create: true
).appendingPathComponent("marmot", isDirectory: true)
try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
var values = URLResourceValues()
values.isExcludedFromBackup = true
try root.setResourceValues(values)
```

On macOS, `getApplicationSupportDirectory()` adds your bundle id, so append `Bundle.main.bundleIdentifier!` before `marmot` (see `example/macos/Runner/AppDelegate.swift`).

## Android

`getApplicationSupportDirectory()` is `filesDir`, the `file` backup domain. Point `<application>` in `AndroidManifest.xml` at two rule files:

```xml
<application
    android:dataExtractionRules="@xml/data_extraction_rules"
    android:fullBackupContent="@xml/backup_rules"
    ...>
```

`res/xml/data_extraction_rules.xml` (Android 12+):

```xml
<data-extraction-rules>
    <cloud-backup>
        <exclude domain="file" path="marmot/"/>
    </cloud-backup>
    <device-transfer>
        <exclude domain="file" path="marmot/"/>
    </device-transfer>
</data-extraction-rules>
```

`res/xml/backup_rules.xml` (Android 11 and older):

```xml
<full-backup-content>
    <exclude domain="file" path="marmot/"/>
</full-backup-content>
```

## Windows

Put the root under `%LOCALAPPDATA%`, for example `%LOCALAPPDATA%\<your app>\marmot`. Don't use `getApplicationSupportDirectory()` there: it returns Roaming AppData (`path_provider_windows` 2.3.0, line 120), which follows the user to other machines. Never use Documents or OneDrive either.

## Downgrades

Downgrades aren't supported: each upstream release can migrate the account database one way ([0.21.0 integration guide](https://github.com/marmot-protocol/mdk/blob/v0.21.0/docs/integration/0.21.0.md#L18-L20)). Update every process that opens the root together.
