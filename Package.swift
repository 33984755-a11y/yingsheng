// swift-tools-version: 5.10

import PackageDescription

let package = Package(
    name: "Yingsheng",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .executable(name: "Yingsheng", targets: ["Yingsheng"])
    ],
    targets: [
        .executableTarget(
            name: "Yingsheng",
            path: "Sources/Yingsheng",
            // Declare the sound pack as a resource. SwiftPM executable targets
            // do not generate a usable Bundle.module/resource bundle, so the
            // build/release scripts copy these WAV files into the .app bundle manually.
            resources: [
                .copy("../../Resources/Sounds/yingsheng-pack")
            ]
        ),
        .testTarget(
            name: "YingshengTests",
            dependencies: ["Yingsheng"],
            path: "Tests/YingshengTests"
        )
    ]
)
