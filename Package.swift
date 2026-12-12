// swift-tools-version: 5.9
// Mappls World SDK for Apple platforms, 0.9.0.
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
        .binaryTarget(name: "MapplsSDK", url: "https://developers.mappls.world/apple/0.9.0/MapplsSDK-0.9.0.xcframework.zip", checksum: "64ff162af3932a8421f3e428933a69c010da88d5ffe4440520aa2381b8b9fad3"),
        .binaryTarget(name: "MapplsNavigation", url: "https://developers.mappls.world/apple/0.9.0/MapplsNavigation-0.9.0.xcframework.zip", checksum: "3529d352460814953c87a3df064dd12f9724596ddc2fee94fa9a15f8e0d6015e"),
        .binaryTarget(name: "MapplsImmersive", url: "https://developers.mappls.world/apple/0.9.0/MapplsImmersive-0.9.0.xcframework.zip", checksum: "89cbbecf32cf8032ad7e639ca16e578032defc48ea1b6e1486ede3b02cec1529"),
        .binaryTarget(name: "ImmersiveMath", url: "https://developers.mappls.world/apple/0.9.0/ImmersiveMath-0.9.0.xcframework.zip", checksum: "b6bdf0f45bc814adfe897066f4af515e4a460d96d933050eb584f5f9be02d44b"),
        .binaryTarget(name: "ImmersiveCamera", url: "https://developers.mappls.world/apple/0.9.0/ImmersiveCamera-0.9.0.xcframework.zip", checksum: "d9383c0ddbb3809dc39b8ad8cac5748da7679a79300ffc1df06447776e83f5e0"),
        .binaryTarget(name: "ImmersiveData", url: "https://developers.mappls.world/apple/0.9.0/ImmersiveData-0.9.0.xcframework.zip", checksum: "c31d85467a3a72ce283880d479acae03b68d03cbae8664c7fd824e81d0d626da"),
        .binaryTarget(name: "MapplsMaps", url: "https://developers.mappls.world/apple/0.9.0/MapplsMaps-0.9.0.xcframework.zip", checksum: "267b5fded845dff73486f9a2c51407db963d67385012c4ab60cade1fb56036a8"),
    ]
)
