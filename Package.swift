// swift-tools-version: 6.1
import PackageDescription
import Foundation

let skipstone = [Target.PluginUsage.plugin(name: "skipstone", package: "skip")]

let package = Package(
    name: "skipapp-lottiedemo",
    defaultLocalization: "en",
    platforms: [.iOS(.v16), .macOS(.v13), .tvOS(.v16), .watchOS(.v9), .macCatalyst(.v16)],
    products: [
        .library(name: "LottieDemoApp", type: .dynamic, targets: ["LottieDemo"]),
    ],
    dependencies: [
        .package(url: "https://github.com/skiptools/skip.git", from: "1.6.36"),
        .package(url: "https://github.com/skiptools/skip-ui.git", from: "1.46.0"),
        .package(url: "https://github.com/skiptools/skip-motion.git", "0.7.2"..<"2.0.0")
    ],
    targets: [
        .target(name: "LottieDemo", dependencies: [.product(name: "SkipUI", package: "skip-ui"), .product(name: "SkipMotion", package: "skip-motion")], resources: [.process("Resources")], plugins: skipstone),
        .testTarget(name: "LottieDemoTests", dependencies: ["LottieDemo", .product(name: "SkipTest", package: "skip")], resources: [.process("Resources")], plugins: skipstone),
    ]
)
