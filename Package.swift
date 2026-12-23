// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "RTRootNavigationController",
    platforms: [.iOS(.v11)],
    products: [
        .library(name: "RTRootNavigationController", targets: ["RTRootNavigationController"])
    ],
    dependencies: [
        .package(url: "https://github.com/rickytan/RTInteractivePush.git", .branch("master"))
    ],
    targets: [
        .target(
            name: "RTRootNavigationController",
            dependencies: [
                .product(name: "RTInteractivePush", package: "rtinteractivepush")
            ],
            path: "RTRootNavigationController/Classes",
            publicHeadersPath: ".",
            cSettings: [
                .define("RT_INTERACTIVE_PUSH", to: "1")
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("Foundation")
            ]
        )
    ]
)
