# BUILD_LOCALLY.md — building Bargon on your own machine

This is for a reader who has never built Flutter. CI is the canonical builder;
these steps reproduce it locally.

## Prerequisites

1. Install Flutter stable 3.50.1 (exact pin — see MATRIX.md):
   `git clone --depth 1 -b stable https://github.com/flutter/flutter.git`
   Checkout tag `3.50.1`.
2. Install Android Studio with the latest Android SDK (compileSdk 35).
3. Install JDK 17 (Temurin).
4. Accept Android SDK licences: `flutter doctor --android-licences`

## Clone and configure

```
git clone https://github.com/Pillow1243/PDF.git
cd PDF
git checkout arena/7fb22af6-pdf   # or the current release branch
```

Create `android/local.properties`:
```
flutter.sdk=/path/to/flutter
```

Create `android/key.properties` (release builds only):
```
storePassword=<keystore password>
keyAlias=bargon-release
keyPassword=<key password>
```

Place the release keystore at `android/keys/bf-release.jks`.

## Build

Debug APK:
```
flutter pub get
flutter build apk --debug
```

Release APKs:
```
flutter pub get
flutter build apk --release --split-per-abi
```

This produces:
- `build/app/outputs/flutter-apk/app-release.apk` (universal)
- `build/app/outputs/flutter-apk/app-arm64-v8a-release.apk`

## Verify

```
apksigner verify --print-certs build/app/outputs/flutter-apk/app-release.apk
aapt2 dump badging build/app/outputs/flutter-apk/app-release.apk | head -20
sha256sum build/app/outputs/flutter-apk/*.apk
```

The Phase 0 APK ships with no `INTERNET` permission — confirmed by `aapt2 dump badging`.

## Notes

- `flutter pub get` requires network access to pub.dev. If unavailable, use CI.
- No emulator is required; verify on a physical Android device (minSdk 24+).
