// swift-tools-version: 5.9
//
// IronSourceOperaSDKAdapter 的 Swift Package Manager 配置
//
// 版本号规则：SPM 只支持三段语义化版本，适配器版本 A.B.C.D 映射为 SPM 版本 A.B.(C×100+D)，
// 例如 2.16.1.1 -> 2.16.101、2.17.0.0 -> 2.17.0。四段 tag 仍供 CocoaPods 使用。
//
// 适配器为静态库，由聚合平台在运行时按类名加载，集成方需在 Other Linker Flags 中添加 -ObjC。

import PackageDescription

let package = Package(
    name: "IronSourceOperaSDKAdapter",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "IronSourceOperaSDKAdapter",
            targets: ["IronSourceOperaSDKAdapterTarget"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/operaads/iOS-sdk", exact: "2.16.1"),
        .package(url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package", "9.3.0"..<"10.0.0"),
    ],
    targets: [
        .target(
            name: "IronSourceOperaSDKAdapterTarget",
            dependencies: [
                .target(name: "OpAdxAdapterUnity"),
                .product(name: "OpAdxSdk", package: "iOS-sdk"),
                .product(name: "UnityMediationSDK", package: "LevelPlay-Swift-Package"),
            ],
            path: "Sources/IronSourceOperaSDKAdapterTarget"
        ),
        .binaryTarget(
            name: "OpAdxAdapterUnity",
            path: "OpAdxAdapterUnity.xcframework"
        ),
    ]
)
