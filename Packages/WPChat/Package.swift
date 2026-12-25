// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "WPChat",
    defaultLocalization: "en",
    platforms: [.iOS(.v17)],
    products: [.library(name: "WPChat", targets: ["WPChat"])],
    dependencies: [.package(path: "../WPDesign")],
    targets: [.target(name: "WPChat", dependencies: ["WPDesign"])],
    swiftLanguageModes: [.v6]
)
