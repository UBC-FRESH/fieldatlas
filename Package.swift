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
        .library(
            name: "FieldAtlasAppShell",
            targets: ["FieldAtlasAppShell"]
        ),
    ],
    targets: [
        .target(
            name: "FieldAtlasCore",
            path: "src/fieldatlas_core"
        ),
        .target(
            name: "FieldAtlasAppShell",
            dependencies: ["FieldAtlasCore"],
            path: "app/fieldatlas_ios/sources",
            resources: [
                .process("resources"),
            ]
        ),
        .testTarget(
            name: "FieldAtlasCoreTests",
            dependencies: ["FieldAtlasCore"],
            path: "tests/fieldatlas_core_tests"
        ),
        .testTarget(
            name: "FieldAtlasAppShellTests",
            dependencies: ["FieldAtlasAppShell"],
            path: "tests/fieldatlas_app_shell_tests"
        ),
    ]
)
