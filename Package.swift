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
            checksum: "8be60479544581304679aa87be9d3348e57364ec7aed802358ad40a72536cc62"
        ),
        .binaryTarget(
            name: "AppNexusSDKTarget",
            url: "https://github.com/RingierAdvertising/tagmanager-sdk-ios-appnexus-wrapper/releases/download/9.1.1/AppNexusSDK.xcframework.zip",
            checksum: "8ef800f3eec9683d84b6a8abfcfb7d519a4aaf3a1c36a18bf5c9dee27046a346"
        )
    ]
)
