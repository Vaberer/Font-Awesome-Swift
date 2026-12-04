// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Font-Awesome-Swift",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .tvOS(.v15),
        .visionOS(.v1),
    ],
    products: [
        .library(name: "FontAwesomeSwift", targets: ["FontAwesomeSwift"]),
    ],
    targets: [
        .target(
            name: "FontAwesomeSwift",
            resources: [
                .copy("Resources/fa-solid-900.otf"),
                .copy("Resources/fa-regular-400.otf"),
                .copy("Resources/fa-brands-400.otf"),
                .copy("Resources/LICENSE-FontAwesome.txt"),
            ]
        ),
        .testTarget(
            name: "FontAwesomeSwiftTests",
            dependencies: ["FontAwesomeSwift"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
