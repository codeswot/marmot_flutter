// swift-tools-version: 5.9

import Foundation
import PackageDescription

// The Rust library, a dynamic marmot_flutter.framework per platform. tool/stamp_spm.sh rewrites
// these two lines for each precompiled_<crate hash> release.
let rustURL = "https://github.com/codeswot/marmot_flutter/releases/download/precompiled_303a75f317dcf7302c710fadb2eec37f/MarmotFlutterRust.xcframework.zip"
let rustChecksum = "aa703fe53c7b610832800a203cad4047eefba08130119b296705accbebfeba19"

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
