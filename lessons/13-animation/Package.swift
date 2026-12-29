// swift-tools-version: 6.0
import PackageDescription

// Open this folder in Xcode, choose an iPhone simulator, and use the previews.
let package = Package(
    name: "Practice",
    platforms: [.iOS(.v18)],
    products: [.library(name: "Practice", targets: ["Practice"])],
    targets: [.target(name: "Practice", path: "Practice")]
)
