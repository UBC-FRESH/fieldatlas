// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "fieldatlas",
    platforms: [
        .iOS(.v16),
        .macOS(.v13),
    ],
    products: [
        .library(
            name: "FieldAtlasCore",
            targets: ["FieldAtlasCore"]
        ),
    ],
    targets: [
        .target(
            name: "FieldAtlasCore",
            path: "src/fieldatlas_core"
        ),
        .testTarget(
            name: "FieldAtlasCoreTests",
            dependencies: ["FieldAtlasCore"],
            path: "tests/fieldatlas_core_tests"
        ),
    ]
)
