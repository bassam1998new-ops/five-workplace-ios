// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "WPNow",
    defaultLocalization: "en",
    platforms: [.iOS(.v17)],
    products: [.library(name: "WPNow", targets: ["WPNow"])],
    dependencies: [.package(path: "../WPDesign")],
    targets: [.target(name: "WPNow", dependencies: ["WPDesign"])],
    swiftLanguageModes: [.v6]
)
