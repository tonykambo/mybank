// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "Core",
    platforms: [.iOS("27.0")],
    products: [.library(name: "Core", targets: ["Core"])],
    targets: [.target(name: "Core")],
    swiftLanguageModes: [.v6]
)
