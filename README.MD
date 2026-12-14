# IronSourceOperaSDKAdapter

Opera Ads SDK 的 IronSource (Unity LevelPlay) 聚合平台自定义适配器。

[![CocoaPods Compatible](https://img.shields.io/cocoapods/v/IronSourceOperaSDKAdapter.svg)](https://cocoapods.org/pods/IronSourceOperaSDKAdapter)
[![Platform](https://img.shields.io/cocoapods/p/IronSourceOperaSDKAdapter.svg?style=flat)](https://cocoapods.org/pods/IronSourceOperaSDKAdapter)
[![License](https://img.shields.io/cocoapods/l/IronSourceOperaSDKAdapter.svg?style=flat)](https://github.com/operaads/IronSourceOperaSDKAdapter/blob/main/LICENSE)

[English](README_EN.MD) | 简体中文

## ⚠️ 重要通知：CocoaPods 集成方式变更（自 2.16.1.0 起）

### 发生了什么

CocoaPods 官方公共仓库 **Trunk 已于 2026-12-02 起永久转为只读**，不再接受任何新 pod 或已有 pod 的新版本（详见 [CocoaPods 官方公告](https://blog.cocoapods.org/CocoaPods-Specs-Repo/)）。因此：

- **IronSourceOperaSDKAdapter 在 Trunk 上的最后一个版本为 `2.16.0.0`**，其依赖的 **OpAdxSdk 最后一个版本为 `2.16.0`**。从 `2.16.1.0` 起，二者都无法再通过 `pod 'xxx', '版本号'` 的方式直接安装。
- 已发布到 Trunk 的历史版本**不受影响**，仍可照常安装。
- CocoaPods 工具本身并未被禁用，`pod install` 依然可用；LevelPlay 等聚合平台 SDK 仍按原方式安装，只有 Opera Ads 的两个 pod 需要改为 **git 引用**。

### CocoaPods 用户：如何使用 2.16.1.0 及以后版本

在 `Podfile` 中将 `OpAdxSdk` 和本适配器都改为 git 地址 + tag：

```ruby
# 改动前（从 Trunk 获取）：
# pod 'OpAdxSdk', '2.16.0'
# pod 'IronSourceOperaSDKAdapter', '2.16.0.0'

# 改动后（从 GitHub 获取）：
pod 'OpAdxSdk', :git => 'https://github.com/operaads/iOS-sdk.git', :tag => '2.16.1'
pod 'IronSourceOperaSDKAdapter', :git => 'https://github.com/operaads/IronSourceOperaSDKAdapter.git', :tag => '2.16.1.1'
```

然后执行 `pod install`（如果之前安装过，可执行 `pod update OpAdxSdk IronSourceOperaSDKAdapter`）。

注意事项：

- **`OpAdxSdk` 必须在 Podfile 中显式以 git 方式声明**。适配器的 podspec 依赖 `OpAdxSdk 2.16.1`，而该版本不在 Trunk 上；如果只写适配器一行，`pod install` 会报 `None of your spec sources contain a spec satisfying the dependency: OpAdxSdk (= 2.16.1)`。
- 两个 tag 需要配套：适配器 `2.16.1.x` 对应 OpAdxSdk `2.16.1`（适配器版本号的前三位即为所需的 OpAdxSdk 版本）。
- git 引用**不支持 `~>` 等版本范围**，每次升级需手动修改两处 `:tag`。

### 未来方向：转向 Swift Package Manager

由于 CocoaPods 生态已停止更新，Opera Ads iOS SDK 整体将逐步转向 **Swift Package Manager**。**自 `2.16.1.1` 起，本适配器已支持 SPM**（SPM 版本号为 `2.16.101`，对应规则见下方[安装 > Swift Package Manager](#swift-package-manager推荐)）。推荐新接入以及有条件迁移的项目直接使用 SPM；CocoaPods git 引用方式在过渡期内继续维护。


## 概述

IronSourceOperaSDKAdapter 是一个自定义聚合适配器，使 Opera Advertising SDK (OpAdxSdk) 能够与 IronSource (Unity LevelPlay) 聚合平台无缝集成。该适配器将 Opera Ads SDK 的回调桥接到 LevelPlay 的聚合回调，实现通过 LevelPlay 平台进行广告投放。

## 支持的广告格式

- Banner 广告（标准 320x50、MREC 300x250）
- 插屏广告（Interstitial）
- 激励广告（Rewarded）

## 版本要求

- iOS 13.0+
- IronSource SDK 9.3.0.0+
- OpAdxSdk 2.16.1
- Xcode 16.0+

## 安装

### Swift Package Manager（推荐）

自 `2.16.1.1` 起支持 Swift Package Manager（SPM 版本号 `2.16.101`）。

#### 版本号对应关系

SPM 只支持三段式语义化版本（`x.y.z`），而适配器沿用四段式版本号 `A.B.C.D`（前三段即所依赖的 OpAdxSdk 版本，第四段为适配器自身的修订号）。参照 Google Mobile Ads 官方适配器的做法，SPM 版本号按 **`A.B.(C×100+D)`** 映射：

| 适配器版本（CocoaPods tag） | SPM 版本（SPM tag） | 依赖的 OpAdxSdk |
|---|---|---|
| `2.16.1.1`（当前） | `2.16.101` | `2.16.1` |
| `2.16.1.2`（示例） | `2.16.102` | `2.16.1` |
| `2.17.0.0`（示例） | `2.17.0` | `2.17.0` |

两种 tag 指向同一份 xcframework，只是写法不同；SPM 会自动忽略四段式 tag。

#### 在 Xcode 中添加

1. 选择 **File > Add Package Dependencies...**
2. 输入仓库地址：
   ```
   https://github.com/operaads/IronSourceOperaSDKAdapter
   ```
3. Dependency Rule 选择 **Exact Version**，填入 `2.16.101`
4. 将 `IronSourceOperaSDKAdapter` 添加到 App target。`OpAdxSdk`（精确为 `2.16.1`）和 LevelPlay SDK（`UnityMediationSDK`）会作为依赖自动引入，**无需单独添加**
5. 在 App target 的 **Build Settings > Other Linker Flags** 中添加 **`-ObjC`**（必需）

#### 在 Package.swift 中添加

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

#### 注意事项

- **必须添加 `-ObjC`**：适配器是静态库，由 LevelPlay 在运行时按类名加载，代码中不会直接引用。不加 `-ObjC` 时链接器会把适配器的类裁掉，运行时 LevelPlay 找不到 Opera 适配器，表现为广告无法填充。
- **LevelPlay SDK 版本范围**：SPM 方式会从 [LevelPlay-Swift-Package](https://github.com/ironsource-mobile/LevelPlay-Swift-Package) 拉取 `UnityMediationSDK`，允许的版本范围为 `9.3.0 ..< 10.0.0`。如果你的工程已经通过 SPM 引入了 LevelPlay SDK，版本需落在该范围内。
- **不要混用 CocoaPods 和 SPM**：同一个 SDK（OpAdxSdk、LevelPlay SDK、本适配器）只能选一种方式集成，否则会出现重复符号。
- **从 CocoaPods 迁移**：从 `Podfile` 删除 `OpAdxSdk` 和 `IronSourceOperaSDKAdapter`（如果 LevelPlay SDK 也改用 SPM，一并删除）并执行 `pod install`，再按上面的步骤添加 SPM 依赖。注意 `-ObjC` 原本可能是由 CocoaPods 的 xcconfig 自动带上的，迁移后需要在 App target 中手动添加。

### CocoaPods

在您的 `Podfile` 中添加：

```ruby
# IronSource LevelPlay SDK
pod 'IronSourceSDK', '>= 9.3.0.0'

# Opera Ads SDK
pod 'OpAdxSdk', :git => 'https://github.com/operaads/iOS-sdk.git', :tag => '2.16.1'

# Opera Ads LevelPlay 适配器
pod 'IronSourceOperaSDKAdapter', :git => 'https://github.com/operaads/IronSourceOperaSDKAdapter.git', :tag => '2.16.1.1'
```

然后运行：

```bash
pod install
```

#### 安装失败：CDN HTTP/2 错误

若 `pod install` 报如下错误：

```
[!] CDN: trunk URL couldn't be downloaded: https://cdn.cocoapods.org/Specs/.../xxx.podspec.json
Response: Error in the HTTP2 framing layer
```

这是 CocoaPods CDN 的 HTTP/2 传输层问题，与 Podspec 本身无关（直接用 `curl` 访问该 URL 通常可正常返回 200）。禁用 HTTP/2 后重试即可：

```bash
COCOAPODS_DISABLE_HTTP2=1 pod install
```

## 快速开始

### 1. 初始化 LevelPlay SDK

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

        // Opera Ads SDK 会通过适配器自动初始化

        return true
    }
}
```

### 2. 配置自定义广告网络

在 Unity LevelPlay 后台配置：

1. 登录 [Unity LevelPlay Dashboard](https://app.unity.com/monetization/levelplay)
2. 进入 **LevelPlay** → **Setup** → **SDK Networks**
3. 点击 **Manage Networks** → **Custom Adapter**
4. 填写以下信息：
   - **Network Key**: `operaads`
   - **iOS Adapter Class Name**: `ISOperaAdsCustomAdapter`

### 3. 配置广告位

在 **Ad Units** 页面，添加 Opera Ads 作为广告源：

1. 选择广告位 → **Setup** → **Instances** → **Add Instance**
2. 选择 **Opera Ads** 自定义广告网络
3. 配置实例参数：

**参数映射**：

| LevelPlay 字段 | Key | 说明 |
|---------------|-----|------|
| **App ID** | `appid` | Opera Ads 应用 ID（格式：`pub{}/ep{}/app{}`） |
| **Placement ID** | `placementid` | Opera Ads 广告位 ID（格式：`s{}`） |
| **Bundle ID** | `operaBundleId` | App 在苹果商店的数字 ID |

## 版本历史

### 2.16.1.1 (2026-12-14)
- 修复在 Swift 中 `import OpAdxAdapterUnity` 时编译失败的问题（接口文件中的 `IronSource.ISxxx` 与 IronSource 模块内的同名类 `IronSource` 冲突）。正常接入不需要 import 适配器，不受此问题影响
- 新增 Swift Package Manager 支持，SPM 版本号为 `2.16.101`

### 2.16.1.0 (2026-12-14)
- 升级依赖 OpAdxSdk 至 2.16.1
- CocoaPods Trunk 已只读，CocoaPods 集成改为 git 引用方式（见文档顶部“重要通知”）

### 2.16.0.0 (2026-11-26)
- 升级依赖 OpAdxSdk 至 2.16.0

### 2.15.0.0 (2026-10-10)
- 升级依赖 OpAdxSdk 至 2.15.0

### 2.14.0.0 (2026-09-01)
- 升级依赖 OpAdxSdk 至 2.14.0

### 2.12.1.0 (2026-08-13)
- 升级依赖 OpAdxSdk 至 2.12.1

### 2.12.0.0 (2026-07-31)
- 升级依赖 OpAdxSdk 至 2.12.0

### 2.11.2.0 (2026-07-02)
- 初始版本
- 支持 Banner、Interstitial、Rewarded 广告格式
- 依赖 OpAdxSdk 2.11.2

## 注意事项

### 1. 初始化顺序
Opera Ads SDK 会通过适配器自动初始化，无需手动初始化。

### 2. 适配器类名
LevelPlay 使用统一的适配器类名 `ISOperaAdsCustomAdapter`，所有广告格式共用。

### 3. 错误处理
所有错误都会通过 LevelPlay 的标准错误回调返回，包含详细的错误信息。

### 常见问题

**Q: 广告无法加载？**
A: 检查以下项：
1. LevelPlay 后台自定义广告网络配置是否正确
2. Network Key 是否为 `operaads`
3. iOS Adapter Class Name 是否为 `ISOperaAdsCustomAdapter`
4. 实例参数（appid、placementid、operaBundleId）是否正确
5. 查看日志中的详细错误信息

**Q: 适配器类名找不到？**
A: 确保：
1. `IronSourceOperaSDKAdapter` Pod 已正确安装
2. 清理并重新构建项目

## 示例项目

完整的示例项目请参考：
- [OpAdxSDK Demo - Unity Adapter](https://github.com/operaads/iOS-sdk/tree/main/Demo/UnityAdapter)

## 技术支持

- Email: chenl@opera.com
- 文档: [Opera Ads iOS SDK 文档](https://doc.oa.opera.com/publisher/app/sdk/ios/)
- 问题反馈: [GitHub Issues](https://github.com/operaads/IronSourceOperaSDKAdapter/issues)

## 许可证

本项目采用 MIT 许可证。详见 [LICENSE](LICENSE) 文件。

## 相关链接

- [Opera Ads SDK](https://github.com/operaads/iOS-sdk)
- [Unity LevelPlay 文档](https://developers.is.com/ironsource-mobile/ios/mediation-getting-started-ios/)
- [CocoaPods](https://cocoapods.org/pods/IronSourceOperaSDKAdapter)
