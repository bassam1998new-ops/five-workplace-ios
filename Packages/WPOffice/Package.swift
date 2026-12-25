// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "WPOffice",
    defaultLocalization: "en",
    platforms: [.iOS(.v17)],
    products: [.library(name: "WPOffice", targets: ["WPOffice"])],
    dependencies: [.package(path: "../WPDesign")],
    targets: [.target(name: "WPOffice", dependencies: ["WPDesign"])],
    swiftLanguageModes: [.v6]
)
