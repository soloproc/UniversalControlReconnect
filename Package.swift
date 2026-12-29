// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "UniversalControlReconnect",
    platforms: [.macOS(.v13)],
    targets: [
        .executableTarget(
            name: "UniversalControlReconnect",
            path: "Sources/UniversalControlReconnect",
            exclude: ["Info.plist"]
        ),
        .testTarget(
            name: "UniversalControlReconnectTests",
            dependencies: ["UniversalControlReconnect"],
            path: "Tests/UniversalControlReconnectTests"
        )
    ]
)
