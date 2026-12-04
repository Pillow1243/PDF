# MATRIX.md — build contract for Bargon (com.byteforce.bargon)

Pinned versions and the reason for each pin. Changing a pin requires a new
gate review. This file is the contract the CI builds against.

| Component | Version | Reason |
|---|---|---|
| Flutter | 3.50.1 (exact) | Dart 3.14.0 bundled. Flutter 3.50.1's Gradle plugin checker requires Gradle ≥ 9.3.1, AGP ≥ 9.1.1, Kotlin ≥ 2.4.10. |
| Dart | 3.14.0 | Bundled with Flutter 3.50.1. Matches pubspec SDK constraint ^3.14.0. |
| AGP (Gradle plugin) | 9.1.1 | Required by Flutter 3.50.1 checker; supports compileSdk 36. |
| Gradle | 9.3.1 | Required by Flutter 3.50.1 checker; matches AGP 9.1.1. |
| Kotlin | 2.4.10 | Required by Flutter 3.50.1 checker; matches AGP 9-era Flutter plugin set. |
| compileSdk / targetSdk | 36 | Supported by AGP 9.1.1; latest stable Android SDK at time of writing. |
| minSdk | 24 | Product requirement (§8.4). |
| JDK | Temurin 17 | CI toolchain; matches AGP 9.1.1 requirements. |
| NDK | not required in Phase 0 | Fake engine means no native code; revisit in Phase 1. |
| flutter_riverpod | ^2.6.1 | State management; MIT. |
| go_router | ^14.6.3 | Routing; BSD-3-Clause. |
| url_launcher | ^6.3.1 | External intents (Telegram channel); BSD-3-Clause. |
| flutter_lints | ^5.0.0 | Dev-only lint rule set. |

**What breaks if a pin moves:**
- Flutter < 3.50.0: pubspec requires `>=3.50.0`; `flutter pub get` fails.
- Dart < 3.14.0: SDK constraint `^3.14.0` violated.
- AGP < 9.1.1: Flutter 3.50.1 checker rejects the build; AGP 8.x cannot build compileSdk 36.
- Gradle < 9.3.1: Flutter 3.50.1 checker rejects the build.
- Kotlin < 2.4.10: Flutter 3.50.1 checker rejects the build.
- minSdk < 24: violates product requirement; scoped-storage assumptions break.

**Licences:** All runtime deps MIT/BSD. Fonts SIL OFL 1.1 (notices in THIRD_PARTY_NOTICES). No MuPDF/Ghostscript/Poppler/PyMuPDF.
