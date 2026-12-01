// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "llmstxt-org-llms-txt",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Llmstxt Org Llms Txt", targets: ["Llmstxt Org Llms Txt"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ascii", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/builder", branch: "main"),
        .package(url: "https://github.com/rule-codes/buffer-linear", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/memory-allocation",
            branch: "main",
            traits: ["MemorySmall"]
        ),
        .package(url: "https://github.com/rule-codes/storage", branch: "main", traits: ["Memory"]),
    ],
    targets: [
        .target(
            name: "Llmstxt Org Llms Txt",
            dependencies: [
                .product(name: "ASCII", package: "ascii"),
                .product(name: "RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "Builder", package: "builder"),
                .product(name: "Buffer Linear", package: "buffer-linear"),
                .product(name: "Memory Allocator", package: "memory-allocation"),
                .product(name: "Memory Small", package: "memory-allocation"),
                .product(name: "Storage", package: "storage"),
            ]
        ),
        .testTarget(
            name: "Llmstxt Org Llms Txt Tests",
            dependencies: [
                .target(name: "Llmstxt Org Llms Txt"),
                .product(name: "RFC 3986", package: "ietf-rfc-3986"),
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
