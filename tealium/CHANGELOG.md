## 5.X

[Full documentation](https://docs.tealium.com/platforms/flutter/install/)

### 5.0.0 (Dec 2026)
* **Breaking change:** iOS: Removed CocoaPods support. The plugin is now distributed through Swift Package Manager (SPM) only, which Flutter uses by default since 3.44 (the CocoaPods trunk became read-only on December 2, 2026). Apps that turned SPM off (`enable-swift-package-manager: false` in `pubspec.yaml`, or `flutter config --no-enable-swift-package-manager`) must turn it back on, or stay on `tealium` 4.1.0 and the previous major versions of the companion plugins. See [Swift Package Manager for app developers](https://docs.flutter.dev/packages-and-plugins/swift-package-manager/for-app-developers).
* iOS: Raised the minimum Tealium Swift SDK version to 2.19.0.
    * With the DeviceData collector and memory reporting enabled, memory values (`app_memory_usage`, `memory_free`, `memory_physical`, etc.) are now whole megabytes as integers instead of strings, for example `35` instead of `"35.75MB"`. This also affects the values returned by `gatherTrackData()`. Check any Tealium iQ mappings, extensions or app code that rely on the old string format. `tealium` 4.1.0 can also resolve Tealium Swift 2.19.0, so staying on 4.1.0 does not keep the old format.

## 4.X

[Full documentation](https://docs.tealium.com/platforms/flutter/install/)

### 4.1.0 (Oct 2026)
* Android: Migrated to Flutter's built-in Kotlin support so the plugin builds with Android Gradle Plugin (AGP) 9.0 and later.
* Minimum requirements raised to Flutter 3.44 / Dart 3.12.
* iOS: Raised the minimum tealium-swift version for Swift Package Manager to 2.18.3.

### 4.0.0 (Jun 2026)
* iOS: Added Swift Package Manager (SPM) support alongside CocoaPods. SPM is recommended as CocoaPods moves to read-only (Dec 2026); both remain supported. No action needed for CocoaPods users.
* iOS: Renamed public plugin class: `SwiftTealiumPlugin` → `TealiumPlugin`.
* **Breaking change:** Minimum requirements raised to Flutter 3.41 / Dart 3.11 and iOS 13.0 (from 12.0). Raise your app's iOS deployment target to 13.0 or higher.

## 3.X

[Full documentation](https://docs.tealium.com/platforms/flutter/install/)

### 3.0.1 (Mar 2026)
* Android: Updated TagManagement Dispatcher 1.3.0 → 1.3.1. WebView console messages are now always intercepted, so `I/chromium` logs no longer appear in logcat when `LogLevel.SILENT` is configured.

### 3.0.0 (Feb 2026)
* Breaking change: `initialize` now returns `Future<void>` instead of `Future<bool>`. On failure a `PlatformException` is thrown instead of returning `false`.
* Android & iOS: Fixed all MethodChannel methods to always return a result, preventing unresolved Futures. Critical fixes for `getFromDataLayer`, `gatherTrackData`, `addRemoteCommand`, and `setConsentExpiryListener`. All other methods now also properly resolve their Futures for consistency.
* Android
    * Fixed `IllegalArgumentException` in `gatherTrackData()` and `getFromDataLayer()`—array types from collectors/DataLayer are now converted to Lists.
    * Updated Tealium Kotlin SDK dependencies (Core 1.9.1 → 1.9.2, Collect 1.1.1 → 1.1.4, TagManagement 1.2.3 → 1.3.0, RemoteCommands 1.5.2 → 1.5.3, Lifecycle 1.2.0 → 1.2.3, VisitorService 1.2.1 → 1.2.4)
* iOS
    * Updated Tealium Swift SDK dependencies (2.15 → 2.18)
    * Added `FlutterMethodNotImplemented` response for unknown method calls
* Dart SDK constraint widened to `>=2.18.0 <4.0.0` (adds Dart 3 support)
* Example app: Updated deprecated Flutter APIs (MaterialStateProperty → WidgetStateProperty)

## 2.X

### 2.6.3 (Oct 2025)
* Android fix: RemoteAPI now only enabled when RemoteCommands dispatcher is added.
* Android: Updated deprecated Kotlin methods (toUpperCase/toLowerCase → uppercase/lowercase) for Kotlin 2.1+ compatibility.

### 2.6.2 (May 2025)
* iOS: invoke tealium channel methods from main thread

### 2.6.1 (Feb 2025)
* Bumped Tealium dependencies

### 2.6.0 (Sep 2024)
* Android
    * Fix to resolve missing `namespace` issue when using AGP v8
    * Bumped Tealium dependencies
    * Bumped Android/Kotlin version support

### 2.5.0 (Feb 2024)
* Updated iOS dependencies to support XCode 15
* Increased minimum iOS deployment target to 12.0

### 2.4.1 (Jan 2024)
* Fix: Remote Commands with local mappings incorrectly set as `.webview`

### 2.4.0 (Apr 2023)
* Visitor Service (Android)
    - Fixed a case where event tracking would be delayed whilst fetching an updated visitor profile.
* Lifecycle (Android)
    - Fixed a case where the initial launch event is not sent until the first wake/sleep is triggered.
* Kotlin dependencies updated

### 2.3.0 (Jan 2023)
* `OptionalModule` added to support adding of additional modules
* Adobe Visitor API module support

### 2.2.0 (Jan 2023)
* Support for Visitor Switching
    - New config key: `visitorIdentityKey`
    - New methods: `resetVisitorId()` and `clearStoredVisitorIds()`
    - New Visitor Id Updated listener: `setVisitorIdListener((visitorId) => { /* */ })`
* Tealium Swift/Kotlin SDK Dependency updates

### 2.1.0 (Sep 2022)
* Support for packaged Remote Commands
* Fix for RemoteCommands callback not being executed
* Breaking change - new `addRemoteCommand` method added to accept more flexible implementation. Previous method renamed to `addCustomRemoteCommand`

### 2.0.3 (June 2022)
* Kotlin dependency upgraded to 1.4.1.
* Swift dependency upgraded to 2.6.4.
* Increaseed iOS min version to 11.0.
* Added `overrideCollectProfile` and `sessionCountingEnabled` keys to the config.
* Added `gatherTrackData` method to tealium instance.
* Kotlin: Fixed lifecycle that was being initialized even if not added to the config.

### 2.0.2 (November 2021)
* Updated kotlin and swift tealium dependency versions.

### 2.0.1 (August 2021)
* Kotlin
* Changed collectors to include TimeCollector by default in keeping with Swift.
* Updated Kotlin SDK dependencies
* Fix - LogLevel configuration was being ignored

### 2.0.0 (April 2021)
* Initial release. Updated the plugin to use the Kotlin and Swift libraries.

## 1.X

### 1.2.0 (February 2020)
* Added support for Remote Commands
* Underlying Tealium libraries updated to versions 5.7.0 (Android) and 5.6.6 (iOS)

### 1.0.1 (August 2019)
* Update documentation link

### 1.0.0 (July 2019)
* Initial release
    - Tealium and TealiumLifecycle support for Android and iOS
