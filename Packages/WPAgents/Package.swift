// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "WPAgents",
    defaultLocalization: "en",
    platforms: [.iOS(.v17)],
    products: [.library(name: "WPAgents", targets: ["WPAgents"])],
    dependencies: [.package(path: "../WPDesign")],
    targets: [.target(name: "WPAgents", dependencies: ["WPDesign"])],
    swiftLanguageModes: [.v6]
)
