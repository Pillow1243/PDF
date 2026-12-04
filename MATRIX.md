# MATRIX.md — build contract for Bargon (com.byteforce.bargon)

Pinned versions and the reason for each pin. Changing a pin requires a new
gate review. This file is the contract the CI builds against.

| Component | Version | Reason |
|---|---|---|
| Flutter | 3.50.1 stable | Exact channel-free pin. Dart 3.14.0 bundled. framework revision ae9b586. |
| Dart | 3.14.0 | Bundled with Flutter 3.50.1. Matches pubspec SDK constraint ^3.14.0. |
| AGP (Gradle plugin) | 8.2.0 | Compatible with Flutter 3.50.1 and Kotlin 1.9.22; minSdk 24 support. |
| Gradle | 8.4 | Matches AGP 8.2.0 toolchain. |
| Kotlin | 1.9.22 | Stable, AGP 8.2.0 compatible. |
| compileSdk / targetSdk | 35 | Latest stable Android SDK at time of writing. |
| minSdk | 24 | Product requirement (§8.4). |
| JDK | Temurin 17 | CI toolchain; matches AGP 8.2.0 requirements. |
| NDK | not pinned (prebuilt native artifacts preferred) | Per §8.2, no local compilation required. |
| flutter_riverpod | ^2.6.1 | State management; MIT. |
| go_router | ^14.6.3 | Routing; BSD-3-Clause. |
| url_launcher | ^6.3.1 | External intents (Telegram channel); BSD-3-Clause. |
| flutter_lints | ^5.0.0 | Dev-only lint rule set. |
| flutter SDK download | storage.googleapis.com | Unreachable from this sandbox; CI must fetch. |

**What breaks if a pin moves:**
- Flutter < 3.50.0: pubspec requires `>=3.50.0`; `flutter pub get` fails.
- Dart < 3.14.0: SDK constraint `^3.14.0` violated.
- AGP < 8.2.0: may not support compileSdk 35 / Kotlin 1.9.22.
- minSdk < 24: violates product requirement; scoped-storage assumptions break.
- targetSdk < 35: Android 13+ per-app language behavior changes.

**Licences:** All runtime deps MIT/BSD. Fonts SIL OFL 1.1 (notices in THIRD_PARTY_NOTICES). No MuPDF/Ghostscript/Poppler/PyMuPDF.
