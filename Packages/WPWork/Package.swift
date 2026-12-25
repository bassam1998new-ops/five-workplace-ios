// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "WPWork",
    defaultLocalization: "en",
    platforms: [.iOS(.v17)],
    products: [.library(name: "WPWork", targets: ["WPWork"])],
    dependencies: [.package(path: "../WPDesign")],
    targets: [.target(name: "WPWork", dependencies: ["WPDesign"])],
    swiftLanguageModes: [.v6]
)
