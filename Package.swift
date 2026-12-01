// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "resequencer",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [.library(name: "Resequencer", targets: ["Resequencer"])],
    dependencies: [
        .package(url: "https://github.com/rule-codes/queue", branch: "main"),
        .package(url: "https://github.com/rule-codes/buffer-ring", branch: "main"),
        .package(url: "https://github.com/rule-codes/memory-allocation", branch: "main"),
        .package(url: "https://github.com/rule-codes/index", branch: "main"),
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
    ],
    targets: [
        .target(
            name: "Resequencer",
            dependencies: [
                .product(name: "Queue", package: "queue"),
                .product(name: "Buffer Ring Primitive", package: "buffer-ring"),
                .product(name: "Memory Allocator Protocol", package: "memory-allocation"),
                .product(name: "Index", package: "index"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Cardinal", package: "cardinal"),
            ]
        ),
        .testTarget(
            name: "Resequencer Tests",
            dependencies: [
                .target(name: "Resequencer")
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
