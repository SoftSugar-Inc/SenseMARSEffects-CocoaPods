# SenseMARSEffects

iOS OpenGL ES 版 st_mobile SDK，Pod 版本为 9.10.1。使用 Xcode 15.3 或更新版本，部署目标为 iOS 12 或以上。

## 安装 9.10.1

通过 Git 标签安装发行版：

```ruby
pod 'SenseMARSEffects', :git => 'https://github.com/SoftSugar-Inc/SenseMARSEffects-CocoaPods.git', :tag => '9.10.1'
```

## 本地集成

在应用的 Podfile 中引用本地仓库，路径按实际目录调整：

```ruby
pod 'SenseMARSEffects', :path => '../SenseMARSEffects-CocoaPods'
```

运行 `pod install`，打开生成的 `.xcworkspace`。在 Objective-C 源文件中可直接使用 SDK 接口：

```objc
#include <stdbool.h>
#import <SenseMARSEffects/st_mobile_effect.h>
```

Pod 会链接静态 XCFramework，并把 `SDKEffectsAssets.zip` 和 `SDKSkinDetailAssets.zip` 复制到应用主 bundle。可通过 `[NSBundle.mainBundle pathForResource:@"SDKEffectsAssets" ofType:@"zip"]` 获取路径，并按所用功能配置外部资源。应用需提供自己的 SDK 授权文件及所需模型。

## 平台与版本

真机切片为 arm64，模拟器切片为 x86_64。Pod 将集成目标的模拟器架构限定为 x86_64；同一应用的其他依赖也需支持该架构。请在已授权真机上验证算法和渲染效果。

SDK 来自发布标签 `v9.10_effects_release_1`（提交 `18b91fe8552b12a97848653270b9a23fb83f1e9d`）。SDK 自身的版本、修订号和包类型见 `VERSION`。
