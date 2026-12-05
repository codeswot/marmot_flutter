import Cocoa
import FlutterMacOS

@main
class AppDelegate: FlutterAppDelegate {
  override func applicationWillFinishLaunching(_ notification: Notification) {
    try! excludeMarmotRootFromBackup()
    super.applicationWillFinishLaunching(notification)
  }

  override func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
    return true
  }

  override func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
    return true
  }

  /// Keeps Marmot's root out of Time Machine and iCloud backups: its keys are device-only, and
  /// handoff/ holds plaintext attachment copies. On macOS getApplicationSupportDirectory() adds
  /// the bundle id, so the root is Application Support/<bundle id>/marmot.
  private func excludeMarmotRootFromBackup() throws {
    var root = try FileManager.default.url(
      for: .applicationSupportDirectory, in: .userDomainMask, appropriateFor: nil, create: true
    )
    .appendingPathComponent(Bundle.main.bundleIdentifier!, isDirectory: true)
    .appendingPathComponent("marmot", isDirectory: true)
    try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
    var values = URLResourceValues()
    values.isExcludedFromBackup = true
    try root.setResourceValues(values)
  }
}
