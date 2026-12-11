# imsdkcore_ios_spm

IM SDK 核心组件的 Swift Package Manager 分发仓库。仓库内只有包清单，二进制以 XCFramework 形式随每个版本的 Release 发布。

| 项目 | 说明 |
| --- | --- |
| 产品名 / 模块名 | `CRIMSDKCore` |
| 语言 | Objective-C，可在 Swift 工程中直接使用 |
| 二进制类型 | 静态库，链接进主二进制 |
| 支持架构 | 真机 `arm64`，模拟器 `arm64` / `x86_64` |
| 最低系统 | iOS 11.0 |
| 许可证 | MIT |

## Requirements

- Xcode 15.0 及以上
- iOS 11.0 及以上
- Swift 5.9 及以上

## Installation

### Swift Package Manager

在 Xcode 中打开 `File > Add Package Dependencies…`，输入仓库地址：

```
https://github.com/crbase/imsdkcore_ios_spm.git
```

`Dependency Rule` 选择 `Up to Next Major Version`，添加时勾选产品 `CRIMSDKCore`。

也可以在 `Package.swift` 中声明：

```swift
dependencies: [
    .package(url: "https://github.com/crbase/imsdkcore_ios_spm.git", from: "2.9.3")
],
targets: [
    .target(
        name: "YourTarget",
        dependencies: [
            .product(name: "CRIMSDKCore", package: "imsdkcore_ios_spm")
        ]
    )
]
```

## Usage

Objective-C：

```objc
#import <CRIMSDKCore/CRIMSDKCore.h>
```

Swift：

```swift
import CRIMSDKCore
```

`CRIMSDKCore.h` 为汇总头，其余头文件（`Crim_sdk.objc.h`、`Crim_sdk_callback.objc.h`、`Universe.objc.h`、`ref.h`）按模块拆分，具体接口见头文件注释与配套文档。

## 集成说明

该库是**静态库**，代码会直接链接进 App 主二进制，不会出现在 `Frameworks` 目录里，也不需要 `Embed & Sign`。用 Swift Package Manager 集成时无需额外配置。

真机与模拟器切片均齐全，模拟器可直接编译运行。

如果运行时出现个别类找不到（多由链接器裁剪未直接引用到的符号导致），在 target 的 `Other Linker Flags` 加上 `-ObjC` 即可。

## License

MIT，详见 [LICENSE](LICENSE)。
