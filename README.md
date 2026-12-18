# Wemap SDK Flutter Sample

[![Wemap](https://pbs.twimg.com/profile_images/1116734140177616896/Sby-gTyX_400x400.png)](https://getwemap.com)

A Flutter sample application demonstrating the use of the [`wemap_sdk_flutter`](https://pub.dev/packages/wemap_sdk_flutter) package.

| App version | Package version |
|---|---|
| `1.0.0` | `^1.0.0` |

## Requirements

- [Flutter](https://docs.flutter.dev/get-started/install) `3.44.0` or higher (Dart `3.12.0` or higher)
- **Android:** compileSdk 37, minSdk 24, Android Gradle plugin 9.1 or higher, Java 17
- **iOS:** iOS 15.5 or higher, Xcode 26 or higher
- A Wemap `mapID` and `token` — [contact the Wemap team](https://getwemap.com/en/contact/) to obtain them.

## Installation

1. Clone the repository.
2. Install dependencies:

```shell
flutter pub get
```

> [`FVM`](https://fvm.app) is provided if you want to use the same Flutter version.

> The `wemap_sdk_flutter` package is publicly available on [pub.dev](https://pub.dev/packages/wemap_sdk_flutter). No private registry or credentials are required.

### Android

The Wemap SDK artifacts come from the Wemap Maven repository, declared in [`android/build.gradle`](android/build.gradle).
The project already uses the versions the SDK needs: Android Gradle plugin 9.4.1 in
[`android/settings.gradle`](android/settings.gradle), `compileSdkVersion 37` and Java 17 in
[`android/app/build.gradle`](android/app/build.gradle).

Run the app on an Android device or emulator:

```shell
flutter run
```

<p align="center">
<img src="images/android/android.png" alt="Android: map with the built-in search bar, levels selector, augmented reality and user location buttons, and points of interest list" width="200"/>
</p>

### iOS

The Wemap iOS SDK is installed through Swift Package Manager only, which this project enables in
[`pubspec.yaml`](pubspec.yaml); there is no `Podfile`. Simply run:

```shell
flutter run
```

<p align="center">
<img src="images/ios/ios.png" alt="iOS: map with the built-in search bar, levels selector, augmented reality and user location buttons, and points of interest list" width="200"/>
</p>

## License

See [getwemap.com](https://getwemap.com) for licensing information.
