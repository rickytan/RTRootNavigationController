// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "SwiftPackageIntegration",
    platforms: [.iOS(.v11)],
    products: [
        .library(name: "SwiftPackageIntegration", targets: ["ObjectiveCConsumer"])
    ],
    dependencies: [
        .package(path: "../.."),
        .package(url: "https://github.com/rickytan/RTInteractivePush.git", .branch("master"))
    ],
    targets: [
        .target(
            name: "ObjectiveCConsumer",
            dependencies: [
                .product(name: "RTRootNavigationController", package: "RTRootNavigationController"),
                .product(name: "RTInteractivePush", package: "rtinteractivepush")
            ]
        ),
        .testTarget(
            name: "SwiftPackageIntegrationTests",
            dependencies: [
                "ObjectiveCConsumer",
                .product(name: "RTRootNavigationController", package: "RTRootNavigationController"),
                .product(name: "RTInteractivePush", package: "rtinteractivepush")
            ]
        )
    ]
)
