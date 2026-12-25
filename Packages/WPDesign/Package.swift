// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "WPDesign",
    defaultLocalization: "en",
    platforms: [.iOS(.v17)],
    products: [.library(name: "WPDesign", targets: ["WPDesign"])],
    targets: [
        .target(name: "WPDesign", resources: [.process("Resources")]),
        .testTarget(name: "WPDesignTests", dependencies: ["WPDesign"])
    ],
    swiftLanguageModes: [.v6]
)
