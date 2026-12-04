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
            url: "https://github.com/RingierAdvertising/tagmanager-sdk-ios-appnexus-wrapper/releases/download/9.13.0/OMSDK_Microsoft.xcframework.zip",
            checksum: "8349cb2d6afb530f7b940ec1105005190ef0fec1375c5f8e4bb8580da46e9500"
        ),
        .binaryTarget(
            name: "AppNexusSDKTarget",
            url: "https://github.com/RingierAdvertising/tagmanager-sdk-ios-appnexus-wrapper/releases/download/9.13.0/AppNexusSDK.xcframework.zip",
            checksum: "e6e38cfc5aeb3d4fbe6a6a8f190283f48a3e0779448dd78fc36394fd5a0f5aeb"
        )
    ]
)
