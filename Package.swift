// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorCommunityInAppReview",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorCommunityInAppReview",
            targets: ["InAppReviewPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "InAppReviewPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/InAppReviewPlugin"),
        .testTarget(
            name: "InAppReviewPluginTests",
            dependencies: ["InAppReviewPlugin"],
            path: "ios/Tests/InAppReviewPluginTests")
    ]
)
