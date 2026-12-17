## 4.0.0
* **Breaking change:** iOS: Removed CocoaPods support. The plugin is now distributed through Swift Package Manager (SPM) only, which Flutter uses by default since 3.44. Apps that turned SPM off must turn it back on, or stay on `tealium_braze` 3.1.0 and `tealium` 4.1.0.
* iOS: Raised the minimum tealium-swift version to 2.19.0.
* Updated `tealium` dependency to ^5.0.0.

## 3.1.0
* Android: Migrated to Flutter's built-in Kotlin support so the plugin builds with Android Gradle Plugin (AGP) 9.0 and later.
* Minimum requirements raised to Flutter 3.44 / Dart 3.12.
* Updated `tealium` dependency to ^4.1.0.
* iOS: Raised the minimum tealium-swift version for Swift Package Manager to 2.18.3.
* Android: Raised compileSdk to 35, required by the Braze SDK.

## 3.0.0
* iOS: Added Swift Package Manager (SPM) support alongside CocoaPods. Both remain supported; no action needed for CocoaPods users.
* **Breaking change:** Minimum requirements raised to Flutter 3.41 / Dart 3.11 and iOS 13.0 (from 12.0). Raise your app's iOS deployment target to 13.0 or higher.
* Updated `tealium` dependency to ^4.0.0.

## 2.0.0
* Updated `tealium` dependency to ^3.0.0
* Android: Updated Braze Remote Command to 3.3.0 (Braze SDK v41 support)
* Android: Minimum SDK raised to 25
* iOS: Updated TealiumBraze to ~> 3.6 (BrazeKit v14 support)
* iOS: Updated tealium-swift/Core dependency to ~> 2.18
* Dart SDK constraint widened to `>=2.18.0 <4.0.0` (adds Dart 3 support)

## 1.2.0
* Android
    * Fix to resolve missing `namespace` issue when using AGP v8
    * Bumped Tealium dependencies
    * Bumped Android/Kotlin version support

## 1.1.0
* Updated dependencies for XCode 15
* Increased minimum iOS deployment target to 12.0

## 1.0.0

* Initial release of the Tealium Braze Remote Command plugin
