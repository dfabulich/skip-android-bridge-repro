# skip-android-bridge-repro

`AndroidAssetManager.init(env:peer:)` from [swift-android-native](https://github.com/skiptools/swift-android-native) can't be found by a package that depends on the `AndroidNative` product, when building for Android. [skip-android-bridge](https://github.com/skiptools/skip-android-bridge) hits this in `AssetURLProtocol.swift` with the Swift nightly toolchain.

## Build

You need a Swift toolchain plus the matching Swift SDK for Android, and `ANDROID_NDK_HOME` pointing at an Android NDK. Tested with Swift 6.4.1 and `swift-DEVELOPMENT-SNAPSHOT-2026-12-01-a`, NDK r30.

```
swift build --swift-sdk aarch64-unknown-linux-android28
```

## Expected

The package builds.

## Actual

```
Sources/Client/Client.swift:4:29: error: 'AndroidAssetManager' cannot be constructed because it has no accessible initializers
4 |     _ = AndroidAssetManager.init(env:peer:)
  |                             `- error: 'AndroidAssetManager' cannot be constructed because it has no accessible initializers
```

Adding `import jni` to `Client.swift` makes it build.
