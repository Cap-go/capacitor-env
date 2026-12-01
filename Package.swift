// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorEnv",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorEnv",
            targets: ["EnvPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "EnvPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/EnvPlugin"),
        .testTarget(
            name: "EnvPluginTests",
            dependencies: ["EnvPlugin"],
            path: "ios/Tests/EnvPluginTests")
    ]
)
