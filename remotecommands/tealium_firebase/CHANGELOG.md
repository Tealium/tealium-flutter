## 5.0.0
* **Breaking change:** iOS: Removed CocoaPods support. The plugin is now distributed through Swift Package Manager (SPM) only, which Flutter uses by default since 3.44. Apps that turned SPM off must turn it back on, or stay on `tealium_firebase` 4.1.0 and `tealium` 4.1.0.
* **Breaking change:** iOS: Updated TealiumFirebase to 5.x, which uses Firebase iOS SDK 13 and requires Xcode 26.2 or later. Apps that must stay on Firebase 12 should stay on `tealium_firebase` 4.1.0.
* iOS: Firebase Analytics needs the `-ObjC` linker flag when installed through SPM (CocoaPods used to add it automatically). In Xcode, add `-ObjC` to **Build Settings ▸ Other Linker Flags** of the `Runner` target.
* iOS: Raised the minimum tealium-swift version to 2.19.0, as required by TealiumFirebase 5.x.
* Updated `tealium` dependency to ^5.0.0.

## 4.1.0
* Android: Migrated to Flutter's built-in Kotlin support so the plugin builds with Android Gradle Plugin (AGP) 9.0 and later.
* Minimum requirements raised to Flutter 3.44 / Dart 3.12.
* Updated `tealium` dependency to ^4.1.0.
* iOS: Raised the minimum tealium-swift version for Swift Package Manager to 2.18.3.

## 4.0.0
* iOS: Added Swift Package Manager (SPM) support alongside CocoaPods. Both remain supported; no action needed for CocoaPods users.
* iOS: Renamed public plugin class: `SwiftTealiumFirebasePlugin` → `TealiumFirebasePlugin`.
* **Breaking change:** Minimum requirements raised to Flutter 3.41 / Dart 3.11. iOS deployment target stays 15.0.
* Updated `tealium` dependency to ^4.0.0.

## 3.0.0
* Updated `tealium` dependency to ^3.0.0
* Dart SDK constraint widened to `>=2.18.0 <4.0.0` (adds Dart 3 support)

## 2.0.0
* **BREAKING CHANGES:**
  * Minimum iOS deployment target: 15.0 (previously 12.0)
  * iOS: TealiumFirebase ~> 4.0

## 1.5.0
* Firebase Remote Command dependency update

## 1.4.0
* Android
    * Fix to resolve missing `namespace` issue when using AGP v8
    * Bumped Android/Kotlin version support

## 1.3.0
* Removed arm64 exclusion
* Updated dependencies for XCode 15
* Increased minimum iOS deployment target to 12.0

## 1.2.0
* Upgraded to Firebase Remote Command 3.0, which uses Firebase Analytics 10.7.0+

## 1.1.0

* Fix: Duplicated BuildConfig class

## 1.0.0

* Initial release of Tealium-Firebase for Flutter
* Requires v2.1.0+ of the `tealium` dart package
