// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "effect-exit",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Effect Exit", targets: ["Effect Exit"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/effect", branch: "main", traits: ["Dependency"]),
        .package(url: "https://github.com/rule-codes/dependency", branch: "main"),
        .package(url: "https://github.com/rule-codes/process", branch: "main"),
    ],
    targets: [
        .target(
            name: "Effect Exit",
            dependencies: [
                .product(name: "Effect", package: "effect"),
                .product(name: "Dependency", package: "dependency"),
                .product(name: "Process", package: "process"),
            ]
        ),
        .testTarget(
            name: "Effect Exit Tests",
            dependencies: [
                .target(name: "Effect Exit"),
                .product(name: "Dependency", package: "dependency"),
                .product(name: "Effect", package: "effect"),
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
