// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Practice",
    platforms: [.iOS(.v18), .macOS(.v15)],
    products: [.library(name: "Practice", targets: ["Practice"])],
    targets: [
        .target(name: "Practice", path: "Practice"),
        .testTarget(name: "PracticeTests", dependencies: ["Practice"], path: "Tests"),
    ]
)
