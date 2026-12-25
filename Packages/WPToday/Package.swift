// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "WPToday",
    defaultLocalization: "en",
    platforms: [.iOS(.v17)],
    products: [.library(name: "WPToday", targets: ["WPToday"])],
    dependencies: [.package(path: "../WPDesign")],
    targets: [.target(name: "WPToday", dependencies: ["WPDesign"])],
    swiftLanguageModes: [.v6]
)
