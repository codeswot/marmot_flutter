// swift-tools-version: 5.9

import Foundation
import PackageDescription

// The Rust library, a dynamic marmot_flutter.framework per platform. tool/stamp_spm.sh rewrites
// these two lines for each precompiled_<crate hash> release.
let rustURL = "https://github.com/codeswot/marmot_flutter/releases/download/precompiled_1ad1adbd96428d573fdb461a64faec79/MarmotFlutterRust.xcframework.zip"
let rustChecksum = "0d24aec66150dcafa7b9b3db5d44a9f21d18bb4600050caf424f286950022419"

// A local build (`just xcframework`) wins over the download.
let rust: Target = FileManager.default.fileExists(atPath: Context.packageDirectory + "/MarmotFlutterRust.xcframework")
    ? .binaryTarget(name: "MarmotFlutterRust", path: "MarmotFlutterRust.xcframework")
    : .binaryTarget(name: "MarmotFlutterRust", url: rustURL, checksum: rustChecksum)

let package = Package(
    name: "marmot_flutter",
    platforms: [
        .macOS("15.0")
    ],
    products: [
        .library(name: "marmot-flutter", targets: ["marmot_flutter"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "marmot_flutter",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                "MarmotFlutterRust",
            ],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ],
            // dummy_file.c has no headers to publish
            publicHeadersPath: ".",
            linkerSettings: [
                .linkedFramework("Security"),
                .linkedFramework("SystemConfiguration"),
            ]
        ),
        rust,
    ]
)
