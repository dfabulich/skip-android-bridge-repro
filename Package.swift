// swift-tools-version: 6.1
import PackageDescription

let package = Package(
    name: "Repro",
    platforms: [.macOS(.v14)],
    dependencies: [
        .package(url: "https://github.com/skiptools/swift-android-native.git", exact: "1.5.3"),
    ],
    targets: [
        .target(name: "Client", dependencies: [
            .product(name: "AndroidNative", package: "swift-android-native"),
        ]),
    ]
)
