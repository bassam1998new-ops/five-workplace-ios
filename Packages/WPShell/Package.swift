// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "WPShell",
    defaultLocalization: "en",
    platforms: [.iOS(.v17)],
    products: [.library(name: "WPShell", targets: ["WPShell"])],
    dependencies: [.package(path: "../WPDesign")],
    targets: [
        .target(name: "WPShell", dependencies: ["WPDesign"], resources: [.process("Resources")]),
        .testTarget(name: "WPShellTests", dependencies: ["WPShell"])
    ],
    swiftLanguageModes: [.v6]
)
