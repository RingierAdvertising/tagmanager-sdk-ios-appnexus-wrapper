# TagManagerAppNexusSDK

A Swift Package wrapper for the [AppNexus Mobile SDK](https://github.com/appnexus/mobile-sdk-ios-spm) XCFrameworks.

This package distributes the following frameworks:
- **OMSDK_Microsoft** - Open Measurement SDK
- **AppNexusSDK** - AppNexus Mobile Advertising SDK

## Installation

### Swift Package Manager

Add this package to your Xcode project:

1. In Xcode, go to **File > Add Package Dependencies...**
2. Enter the repository URL:
   ```
   https://github.com/RingierAdvertising/tagmanager-sdk-ios-appnexus-wrapper
   ```
3. Select the version you want to use
4. Click **Add Package**

Or add it to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/RingierAdvertising/tagmanager-sdk-ios-appnexus-wrapper", from: "9.1.1")
]
```

Then add the dependency to your target:

```swift
.target(
    name: "YourTarget",
    dependencies: [
        .product(name: "TagManagerAppNexusSDK", package: "tagmanager-sdk-ios-appnexus-wrapper")
    ]
)
```

## Requirements

- iOS 12.0+
- Swift 5.3+
- Xcode 12.0+

## Releasing a New Version

This repository includes a GitHub Action to automatically download XCFrameworks from the AppNexus CDN and create a tagged release.

### Steps to Release

1. Go to the **Actions** tab in GitHub
2. Select **Release XCFrameworks** workflow
3. Click **Run workflow**
4. Enter the AppNexus SDK version (e.g., `9.1.1`)
5. Click **Run workflow**

The workflow will:
- Download the XCFrameworks from the AppNexus CDN
- Calculate SHA256 checksums
- Update `Package.swift` with the new version and checksums
- Create a git tag for the version
- Create a GitHub Release with the XCFrameworks attached

### Manual Package.swift Update (if needed)

If you need to manually update `Package.swift`:

```swift
.binaryTarget(
    name: "OMSDK_Microsoft",
    url: "https://github.com/RingierAdvertising/tagmanager-sdk-ios-appnexus-wrapper/releases/download/X.Y.Z/OMSDK_Microsoft.xcframework.zip",
    checksum: "CHECKSUM_HERE"
),
.binaryTarget(
    name: "AppNexusSDK",
    url: "https://github.com/RingierAdvertising/tagmanager-sdk-ios-appnexus-wrapper/releases/download/X.Y.Z/AppNexusSDK.xcframework.zip",
    checksum: "CHECKSUM_HERE"
)
```

## Version Compatibility

This package mirrors versions from the official [AppNexus Mobile SDK SPM repository](https://github.com/appnexus/mobile-sdk-ios-spm). Check their releases for compatibility information and changelog.

## License

The XCFrameworks are provided by Microsoft/Xandr under their respective licenses. This wrapper package is provided as-is for convenience.
