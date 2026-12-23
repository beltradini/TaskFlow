// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "TaskFlow",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
    ],
    products: [
        .library(
            name: "TaskFlow",
            targets: ["TaskFlow"]
        ),
    ],
    targets: [
        .target(
            name: "TaskFlow",
            path: "TaskFlow",
            exclude: ["App", "Resources"],
            swiftSettings: [
                .defaultIsolation(MainActor.self),
                .swiftLanguageMode(.v5),
            ]
        ),
        .testTarget(
            name: "TaskFlowTests",
            dependencies: ["TaskFlow"],
            path: "TaskFlowTests"
        ),
    ]
)
