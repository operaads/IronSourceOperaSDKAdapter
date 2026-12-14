# IronSourceOperaSDKAdapter

Custom adapter for integrating Opera Ads SDK with IronSource (Unity LevelPlay) mediation platform.

[![CocoaPods Compatible](https://img.shields.io/cocoapods/v/IronSourceOperaSDKAdapter.svg)](https://cocoapods.org/pods/IronSourceOperaSDKAdapter)
[![Platform](https://img.shields.io/cocoapods/p/IronSourceOperaSDKAdapter.svg?style=flat)](https://cocoapods.org/pods/IronSourceOperaSDKAdapter)
[![License](https://img.shields.io/cocoapods/l/IronSourceOperaSDKAdapter.svg?style=flat)](https://github.com/operaads/IronSourceOperaSDKAdapter/blob/main/LICENSE)

English | [简体中文](README.MD)

## ⚠️ Important: CocoaPods Integration Change (since 2.16.1.0)

### What happened

The official CocoaPods public repository **Trunk became permanently read-only on 2026-12-02** and no longer accepts new pods or new versions of existing pods (see the [CocoaPods announcement](https://blog.cocoapods.org/CocoaPods-Specs-Repo/)). As a result:

- **The last version of IronSourceOperaSDKAdapter on Trunk is `2.16.0.0`**, and the last version of its dependency **OpAdxSdk is `2.16.0`**. Starting from `2.16.1.0`, neither can be installed with `pod 'xxx', 'version'` anymore.
- Versions already published to Trunk are **not affected** and can still be installed as before.
- CocoaPods itself still works and `pod install` is unchanged. The LevelPlay mediation SDK is installed the same way as before; only the two Opera Ads pods need to switch to **git references**.

### CocoaPods users: how to use 2.16.1.0 and later

Change both `OpAdxSdk` and this adapter in your `Podfile` to a git URL + tag:

```ruby
# Before (from Trunk):
# pod 'OpAdxSdk', '2.16.0'
# pod 'IronSourceOperaSDKAdapter', '2.16.0.0'

# After (from GitHub):
pod 'OpAdxSdk', :git => 'https://github.com/operaads/iOS-sdk.git', :tag => '2.16.1'
pod 'IronSourceOperaSDKAdapter', :git => 'https://github.com/operaads/IronSourceOperaSDKAdapter.git', :tag => '2.16.1.1'
```

Then run `pod install` (or `pod update OpAdxSdk IronSourceOperaSDKAdapter` if already installed).

Notes:

- **`OpAdxSdk` must be declared explicitly as a git reference in your Podfile.** The adapter podspec depends on `OpAdxSdk 2.16.1`, which is not on Trunk; declaring only the adapter makes `pod install` fail with `None of your spec sources contain a spec satisfying the dependency: OpAdxSdk (= 2.16.1)`.
- The two tags must match: adapter `2.16.1.x` requires OpAdxSdk `2.16.1` (the first three components of the adapter version are the required OpAdxSdk version).
- Git references **do not support version ranges such as `~>`**; update both `:tag` values manually when upgrading.

### Going forward: moving to Swift Package Manager

As the CocoaPods ecosystem no longer receives updates, Opera Ads iOS SDK is gradually moving to **Swift Package Manager**. **This adapter supports SPM since `2.16.1.1`** (SPM version `2.16.101`; see the mapping in [Installation > Swift Package Manager](#swift-package-manager-recommended) below). New integrations, and projects that can migrate, are recommended to use SPM; the CocoaPods git reference approach remains maintained during the transition.


## Overview

IronSourceOperaSDKAdapter is a custom mediation adapter that enables seamless integration of Opera Advertising SDK (OpAdxSdk) with the IronSource (Unity LevelPlay) mediation platform. This adapter bridges Opera Ads SDK callbacks to LevelPlay mediation callbacks, enabling ad serving through the LevelPlay platform.

## Supported Ad Formats

- Banner Ads (Standard 320x50, MREC 300x250)
- Interstitial Ads
- Rewarded Ads

## Requirements

- iOS 13.0+
- IronSource SDK 9.3.0.0+
- OpAdxSdk 2.16.1
- Xcode 16.0+

## Installation

### Swift Package Manager (Recommended)

Swift Package Manager is supported since `2.16.1.1` (SPM version `2.16.101`).

#### Version mapping

SPM only supports three-part semantic versions (`x.y.z`), while the adapter keeps its four-part version `A.B.C.D` (the first three parts are the required OpAdxSdk version, the fourth is the adapter's own revision). Following the approach of Google Mobile Ads' official adapters, the SPM version is mapped as **`A.B.(C×100+D)`**:

| Adapter version (CocoaPods tag) | SPM version (SPM tag) | Required OpAdxSdk |
|---|---|---|
| `2.16.1.1` (current) | `2.16.101` | `2.16.1` |
| `2.16.1.2` (example) | `2.16.102` | `2.16.1` |
| `2.17.0.0` (example) | `2.17.0` | `2.17.0` |

Both tags point to the same xcframework; SPM simply ignores the four-part tags.

#### Add in Xcode

1. Select **File > Add Package Dependencies...**
2. Enter the repository URL:
   ```
   https://github.com/operaads/IronSourceOperaSDKAdapter
   ```
3. Set Dependency Rule to **Exact Version** and enter `2.16.101`
4. Add `IronSourceOperaSDKAdapter` to your app target. `OpAdxSdk` (pinned to `2.16.1`) and the LevelPlay SDK (`UnityMediationSDK`) are pulled in automatically as dependencies — **no need to add them separately**
5. Add **`-ObjC`** to your app target's **Build Settings > Other Linker Flags** (required)

#### Add in Package.swift

```swift
dependencies: [
    .package(url: "https://github.com/operaads/IronSourceOperaSDKAdapter", exact: "2.16.101")
],
targets: [
    .target(
        name: "YourApp",
        dependencies: [
            .product(name: "IronSourceOperaSDKAdapter", package: "IronSourceOperaSDKAdapter")
        ]
    )
]
```

#### Notes

- **`-ObjC` is required**: the adapter is a static library loaded by LevelPlay by class name at runtime and is never referenced directly in code. Without `-ObjC` the linker strips the adapter classes, LevelPlay cannot find the Opera adapter at runtime, and ads will not fill.
- **LevelPlay SDK version range**: SPM pulls `UnityMediationSDK` from [LevelPlay-Swift-Package](https://github.com/ironsource-mobile/LevelPlay-Swift-Package) within `9.3.0 ..< 10.0.0`. If your project already adds the LevelPlay SDK via SPM, its version must fall within this range.
- **Do not mix CocoaPods and SPM**: each SDK (OpAdxSdk, the LevelPlay SDK, this adapter) must be integrated in only one way, otherwise you will get duplicate symbols.
- **Migrating from CocoaPods**: remove `OpAdxSdk` and `IronSourceOperaSDKAdapter` from your `Podfile` (and the LevelPlay SDK too if you move it to SPM), run `pod install`, then add the SPM dependency as above. `-ObjC` may previously have come from the CocoaPods xcconfig, so add it to your app target manually after migrating.

### CocoaPods

Add the following to your `Podfile`:

```ruby
# IronSource LevelPlay SDK
pod 'IronSourceSDK', '>= 9.3.0.0'

# Opera Ads SDK
pod 'OpAdxSdk', :git => 'https://github.com/operaads/iOS-sdk.git', :tag => '2.16.1'

# Opera Ads LevelPlay Adapter
pod 'IronSourceOperaSDKAdapter', :git => 'https://github.com/operaads/IronSourceOperaSDKAdapter.git', :tag => '2.16.1.1'
```

Then run:

```bash
pod install
```

#### Installation Failure: CDN HTTP/2 Error

If `pod install` fails with the following error:

```
[!] CDN: trunk URL couldn't be downloaded: https://cdn.cocoapods.org/Specs/.../xxx.podspec.json
Response: Error in the HTTP2 framing layer
```

This is an HTTP/2 transport-layer issue with the CocoaPods CDN, not a problem with the Podspec itself (fetching the same URL directly via `curl` usually returns 200). Retry with HTTP/2 disabled:

```bash
COCOAPODS_DISABLE_HTTP2=1 pod install
```

## Quick Start

### 1. Initialize LevelPlay SDK

```swift
import IronSource

class AppDelegate: UIResponder, UIApplicationDelegate {

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {

        let requestBuilder = LPMInitRequestBuilder(appKey: "YOUR_APP_KEY")
        let initRequest = requestBuilder.build()
        LevelPlay.initWith(initRequest) { config, error in
            if let error = error {
                print("LevelPlay initialization failed: \(error)")
            } else {
                print("LevelPlay SDK initialized")
            }
        }

        // Opera Ads SDK will be auto-initialized by the adapter

        return true
    }
}
```

### 2. Configure Custom Ad Network

In the Unity LevelPlay dashboard:

1. Sign in to the [Unity LevelPlay Dashboard](https://app.unity.com/monetization/levelplay)
2. Navigate to **LevelPlay** → **Setup** → **SDK Networks**
3. Click **Manage Networks** → **Custom Adapter**
4. Fill in the following information:
   - **Network Key**: `operaads`
   - **iOS Adapter Class Name**: `ISOperaAdsCustomAdapter`

### 3. Configure Ad Units

On the **Ad Units** page, add Opera Ads as an ad source:

1. Select an ad unit → **Setup** → **Instances** → **Add Instance**
2. Select **Opera Ads** custom network
3. Configure the instance parameters:

**Parameter Mapping**:

| LevelPlay Field | Key | Description |
|-----------------|-----|-------------|
| **App ID** | `appid` | Your Opera Ads Application ID (format: `pub{}/ep{}/app{}`) |
| **Placement ID** | `placementid` | Your Opera Ads Placement ID (format: `s{}`) |
| **Bundle ID** | `operaBundleId` | Your iOS App Store ID |

## Version History

### 2.16.1.1 (2026-12-14)
- Fixed a compile error when doing `import OpAdxAdapterUnity` in Swift (the module interface's `IronSource.ISxxx` conflicted with the `IronSource` class inside the IronSource module). Normal integrations don't import the adapter and were not affected
- Added Swift Package Manager support; SPM version is `2.16.101`

### 2.16.1.0 (2026-12-14)
- Upgraded OpAdxSdk dependency to 2.16.1
- CocoaPods Trunk is read-only; CocoaPods integration now uses git references (see "Important" at the top)

### 2.16.0.0 (2026-11-26)
- Upgraded OpAdxSdk dependency to 2.16.0

### 2.15.0.0 (2026-10-10)
- Upgraded OpAdxSdk dependency to 2.15.0

### 2.14.0.0 (2026-09-01)
- Upgraded OpAdxSdk dependency to 2.14.0

### 2.12.1.0 (2026-08-13)
- Upgraded OpAdxSdk dependency to 2.12.1

### 2.12.0.0 (2026-07-31)
- Upgraded OpAdxSdk dependency to 2.12.0

### 2.11.2.0 (2026-07-02)
- Initial release
- Support for Banner, Interstitial, and Rewarded ad formats
- Depends on OpAdxSdk 2.11.2

## Important Notes

### 1. Initialization Order
Opera Ads SDK is automatically initialized through the adapter. No manual initialization is required.

### 2. Adapter Class Name
LevelPlay uses a unified adapter class name `ISOperaAdsCustomAdapter` shared across all ad formats.

### 3. Error Handling
All errors are returned through LevelPlay's standard error callbacks with detailed error information.

### Common Issues

**Q: Ads not loading?**
A: Check the following:
1. Verify custom network configuration in LevelPlay dashboard is correct
2. Ensure Network Key is `operaads`
3. Ensure iOS Adapter Class Name is `ISOperaAdsCustomAdapter`
4. Verify instance parameters (appid, placementid, operaBundleId) are correct
5. Check console logs for detailed error messages

**Q: Adapter class not found?**
A: Make sure:
1. `IronSourceOperaSDKAdapter` Pod is correctly installed
2. Clean and rebuild your project

## Sample Project

For a complete sample project, see:
- [OpAdxSDK Demo - Unity Adapter](https://github.com/operaads/iOS-sdk/tree/main/Demo/UnityAdapter)

## Technical Support

- Email: chenl@opera.com
- Documentation: [Opera Ads iOS SDK Documentation](https://doc.oa.opera.com/publisher/app/sdk/ios/)
- Issue Tracker: [GitHub Issues](https://github.com/operaads/IronSourceOperaSDKAdapter/issues)

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) file for details.

## Related Links

- [Opera Ads SDK](https://github.com/operaads/iOS-sdk)
- [Unity LevelPlay Documentation](https://developers.is.com/ironsource-mobile/ios/mediation-getting-started-ios/)
- [CocoaPods](https://cocoapods.org/pods/IronSourceOperaSDKAdapter)
