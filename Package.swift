// swift-tools-version: 5.9
// Mappls World SDK for Apple platforms, 0.10.0.
//
// Add this package to your app and pick the products you use. Each product brings every framework it needs at run time,
// so one product is enough; several are fine.
import PackageDescription

let package = Package(
    name: "MapplsWorld",
    platforms: [.iOS(.v16), .macOS(.v13), .tvOS(.v17)],
    products: [
        .library(name: "MapplsSDK", targets: ["MapplsSDK"]),
        .library(name: "MapplsNavigation", targets: ["MapplsNavigation", "MapplsSDK"]),
        .library(name: "MapplsImmersive", targets: ["MapplsImmersive", "ImmersiveData", "ImmersiveCamera", "ImmersiveMath"]),
        .library(name: "MapplsMaps", targets: ["MapplsMaps", "MapplsSDK", "MapplsMapsRenderer"]),
    ],
    dependencies: [
        .package(url: "https://github.com/maplibre/maplibre-gl-native-distribution", exact: "7.1.0"),
    ],
    targets: [
        .target(name: "MapplsMapsRenderer", dependencies: [.product(name: "MapLibre", package: "maplibre-gl-native-distribution")], path: "Sources/MapplsMapsRenderer"),
        .binaryTarget(name: "MapplsSDK", url: "https://developers.mappls.world/apple/0.10.0/MapplsSDK-0.10.0.xcframework.zip", checksum: "cb097a9de3e600df427e716d8ebfe2954fb50649e04c66bb2f5fd881606674e1"),
        .binaryTarget(name: "MapplsNavigation", url: "https://developers.mappls.world/apple/0.10.0/MapplsNavigation-0.10.0.xcframework.zip", checksum: "c8842307d8072d5f181e50d41e67bcaf088009663d81aad3776825b0d7e70994"),
        .binaryTarget(name: "MapplsImmersive", url: "https://developers.mappls.world/apple/0.10.0/MapplsImmersive-0.10.0.xcframework.zip", checksum: "b9fa578b1c8d2b840f7dd80885592487424c47dc332067972766dc673cd33918"),
        .binaryTarget(name: "ImmersiveMath", url: "https://developers.mappls.world/apple/0.10.0/ImmersiveMath-0.10.0.xcframework.zip", checksum: "7ae6a45407fbf024beb1571b3d995efbb96f4460a6f18c2557d9365b64b17b2e"),
        .binaryTarget(name: "ImmersiveCamera", url: "https://developers.mappls.world/apple/0.10.0/ImmersiveCamera-0.10.0.xcframework.zip", checksum: "8df15ae7bd29329522c4386bc9b72b1d6765eb0d816b5555fa18eeac268f6956"),
        .binaryTarget(name: "ImmersiveData", url: "https://developers.mappls.world/apple/0.10.0/ImmersiveData-0.10.0.xcframework.zip", checksum: "5c1d4f707144b7acd9fd08d737602ba97bb8e30dde7644767f2fc4081340f530"),
        .binaryTarget(name: "MapplsMaps", url: "https://developers.mappls.world/apple/0.10.0/MapplsMaps-0.10.0.xcframework.zip", checksum: "de2214d153266aec2132615b64f6665c7c7e731ddf1957e0685e3dc2d2f8cdd2"),
    ]
)
