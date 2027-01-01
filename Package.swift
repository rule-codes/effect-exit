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
        .library(name: "Effect Exit", targets: ["Effect Exit"]),
        .library(name: "Effect Exit Dependency", targets: ["Effect Exit Dependency"]),
    ],
    traits: [
        .trait(name: "Dependency", description: "Effect Exit Dependency: `Effect.Exit.perform(code:)` and the key of the exit handler in the dependency values")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/effect", branch: "main", traits: [.trait(name: "Dependency", condition: .when(traits: ["Dependency"]))]),
        .package(url: "https://github.com/rule-codes/dependency", branch: "main"),
        .package(url: "https://github.com/rule-codes/process", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "Effect Exit",
            dependencies: [
                .product(name: "Effect", package: "effect"),
                .product(name: "Process", package: "process"),
                .product(name: "Process Current", package: "process"),
            ]
        ),
        .target(
            name: "Effect Exit Dependency",
            dependencies: [
                .target(name: "Effect Exit"),
                .product(name: "Effect", package: "effect", condition: .when(traits: ["Dependency"])),
                .product(name: "Effect Dependency", package: "effect", condition: .when(traits: ["Dependency"])),
                .product(name: "Dependency", package: "dependency", condition: .when(traits: ["Dependency"])),
            ]
        ),
        .testTarget(
            name: "Effect Exit Tests",
            dependencies: [
                .target(name: "Effect Exit"),
                .product(name: "Effect", package: "effect"),
            ]
        ),
        .testTarget(
            name: "Effect Exit Dependency Tests",
            dependencies: [
                .target(name: "Effect Exit"),
                .target(name: "Effect Exit Dependency"),
                .product(name: "Effect", package: "effect"),
                .product(name: "Dependency", package: "dependency", condition: .when(traits: ["Dependency"])),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions", condition: .when(traits: ["Dependency"])),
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
