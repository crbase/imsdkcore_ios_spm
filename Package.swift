// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "imsdkcore_ios_spm",
    platforms: [
        .iOS("11.0")
    ],
    products: [
        .library(
            name: "CRIMSDKCore",
            targets: ["CRIMSDKCore"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "CRIMSDKCore",
            url: "https://github.com/crbase/imsdkcore_ios_spm/releases/download/2.9.3/CRIMSDKCore.xcframework.zip",
            checksum: "a270e397376669b75ad9b207652372437520097a2557f211be5cdd3dddc79c1a"
        )
    ]
)
