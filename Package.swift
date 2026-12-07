// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "bluesky-atproto",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Bluesky Atproto", targets: ["Bluesky Atproto"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/bluesky", branch: "main"),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-8259", branch: "main"),
    ],
    targets: [
        .target(
            name: "Bluesky Atproto",
            dependencies: [
                .product(name: "Bluesky", package: "bluesky"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259"),
            ]
        ),
        .testTarget(
            name: "Bluesky Atproto Tests",
            dependencies: [
                .target(name: "Bluesky Atproto"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
