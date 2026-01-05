// swift-tools-version:5.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AppNexusSDK",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(
            name: "AppNexusSDK",
            targets: [
                "OMSDK_Microsoft",
                "AppNexusSDKTarget"
            ]
        )
    ],
    targets: [
        .binaryTarget(
            name: "OMSDK_Microsoft",
            url: "https://github.com/RingierAdvertising/tagmanager-sdk-ios-appnexus-wrapper/releases/download/9.1.1/OMSDK_Microsoft.xcframework.zip",
            checksum: "[CHECKSUM_PLACEHOLDER_OMSDK]"
        ),
        .binaryTarget(
            name: "AppNexusSDKTarget",
            url: "https://github.com/RingierAdvertising/tagmanager-sdk-ios-appnexus-wrapper/releases/download/9.1.1/AppNexusSDK.xcframework.zip",
            checksum: "[CHECKSUM_PLACEHOLDER_APPNEXUS]"
        )
    ]
)
