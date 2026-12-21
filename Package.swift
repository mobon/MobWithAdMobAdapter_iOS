// swift-tools-version:5.8

import PackageDescription

let package = Package(
    name: "MobWithAdMobAdapter",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "MobWithAdMobAdapter",
            targets: ["MobWithAdMobAdapterTarget"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/mobon/MobWithAdSDK_SPM.git", .upToNextMinor(from: "1.3.38")),
        .package(url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git", .upToNextMinor(from: "12.14.0"))
    ],
    targets: [
        .binaryTarget(
            name: "MobWithAdMobAdapter",
            url: "https://github.com/mobon/MobWithAdMobAdapter_iOS/releases/download/12.14.0/MobWithAdMobAdapter.xcframework.zip",
            checksum: "d5f2ea8c81699f54e1ab2f50acf4832fa2cc299e8c7278534d6be352f43ececa"
        ),
        .target(
            name: "MobWithAdMobAdapterTarget",
            dependencies: [
                .target(name: "MobWithAdMobAdapter"),
                .product(name: "MobWithADSDK", package: "MobWithAdSDK_SPM"),
                .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads")
            ],
            path: "Sources/MobWithAdMobAdapterTarget"
        )
    ]
)