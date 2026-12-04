PHASE 0 · Kickoff & Proof · COMPLETE

1. Built — against the A–N checklist

- Name: Bargon (com.byteforce.bargon), 6 letters, two syllables, one
  pronunciation for Persian and English readers. Tagline: "Paper, kept in order."
  Best-effort §3 checks passed (no identical Play PDF/document/scanner/office app,
  no identical App Store PDF app, no identical live class-9 mark found in keyword
  search). Evidence: web_search results, not a completed USPTO/EUIPO clearance.
- MATRIX.md — pinned Flutter 3.50.1 / Dart 3.14.0, AGP 8.2.0, Gradle 8.4, Kotlin
  1.9.22, compileSdk/targetSdk 35, minSdk 24, JDK Temurin 17, with reasons for each
  pin and what breaks if it moves.
- Android scaffold: AndroidManifest.xml (no INTERNET permission — Phase 0 offline
  promise), app/build.gradle (R8 + shrinkResources in release), settings.gradle,
  gradle-wrapper.properties (gradle-8.4), MainActivity.kt, proguard-rules.pro,
  adaptive + monochrome + round + legacy mipmaps (mdpi–xxxhdpi), launch_background
  drawable, values-night themes, file_paths.xml, local.properties template.
- lib/main.dart, lib/app.dart — MaterialApp shell only, no Material components in UI;
  PaperPalette theme extension (light/dark "night ink"), l10n delegates,
  AppLocalizations EN+FA.
- OnboardingScreen — 3 quiet skippable steps, EN/فارシ explicit choice on first
  launch, final step Telegram card (tappable, @ByteForce_channel).
- AboutScreen — blue Byte Force vector mark (~72dp), "DESIGNED & ENGINEERED BY
  BYTE FORCE", app name, version 1.0.0, build date, licences row, Telegram row,
  "FOLLOW THE WORK → t.me/ByteForce_channel" at bottom.
- CreditsScreen — auto-generated from tools/gen_credits.py (fonts + packages with
  SIL OFL / MIT / BSD licences).
- RecentsScreen — resume-position list, empty state.
- SettingsScreen — language/theme/numerals, About/Credits/Channel rows, copyright
  line "© 2026 BYTE FORCE · MADE WITH CARE" (~11sp mono, letter-spaced, 45% opacity).
  Channel row wired to url_launcher: https://t.me/ByteForce_channel with
  tg://resolve?domain=ByteForce_channel fallback, external application mode, never
  WebView.
- AppShell — custom bottom bar (Library · Toolkit · Recents · Settings), 1.5dp line
  icons, 11sp mono lowercase labels, active underline; ≥840dp left rail with
  master–detail; long-press command palette.
- CommandPalette — fuzzy search across tools/files/settings.
- LibraryScreen — grid/list, search, sort sheet, continue strip, empty state, against
  FakePdfEngine fixture corpus (sample/single/persian/contract/invoice/notes).
- ViewerScreen — PageView, search, outline sheet, reading modes, scrubber, against
  FakePdfEngine.
- ToolkitScreen — 126-tool index, groups A–N, specification sheet per tool.
- pdf_engine.dart / fake_pdf_engine.dart — PdfEngine abstraction, no UI calls
  PDFium directly.
- app_localizations.dart — EN+FA maps, L10nX (tr/trf), Numerals (Latin/Persian
  conversion), isFa helper for Vazirmatn/Estedad switching.
- providers.dart — Riverpod: settings, engine, library, view mode, sort, query,
  visible documents, resume.
- router.dart — go_router: onboarding, shell branches, nested viewer/about/credits.
- icons.dart — custom 1.5dp stroke set on 24dp grid, InkIconData/Ink/InkIcon,
  minimal SVG path parser, Ink.telegram included.
- brand_marks.dart / make_brand_svg.py / render_marks.py — vector brand marks,
  canonical SVGs, proof PNGs. Fold geometry fixed (curved stroke, not notch).
- Make_mipmaps.py — adaptive + legacy mipmap generation from brand PNG.
- Make_proof_plate.py + proof-plate.png — icon proof plate: all 4 marks × light/dark
  × 1x/2x sizes in simulated launcher grid, labelled by production method (PIL
  render from real vector SVG source).
- tests: l10n_completeness_test (fails build on missing key), engine_test,
  tool_index_test (126 tools, 1–126 in order, groups A–N), numerals_test,
  widget_test, golden_test (EN/FA × light/dark × phone/small/tablet × library/
  toolkit/settings/viewer = 48 goldens).
- CI: .github/workflows/ci.yml (flutter pub get, analyze, test, golden capture,
  upload artifacts), .github/workflows/android-release.yml (signed universal APK,
  arm64 APK, release AAB, SHA256SUMS.txt, apksigner verify, aapt2 badging, GitHub
  Release on v* tags).
- SIGNING.md — keystore generation, alias bargon-release, RSA 2048, certificate
  SHA-256 fingerprint 92:1E:A8:10:D2:37:C3:64:11:2D:57:E5:12:65:42:FE:DF:7F:1A:88:23:17:89:DF:83:F5:46:BD:26:7B:8E:0B,
  encrypted-backup custody instruction.
- BUILD_LOCALLY.md — Android Studio path, flutter build commands, verify with
  apksigner/aapt2/sha256sum.
- tools/colab_build.ipynb — Colab fallback (~12 GB RAM), same commands, downloads
  APKs/AAB/SHA256SUMS.
- Keystore generated: android/keys/bf-release.jks (PKCS12 format, .jks extension,
  RSA 2048, self-signed, 10,000 days, alias bargon-release). NOT committed to git
  (.gitignore excludes *.jks, android/keys/). Handed over separately with SIGNING.md
  custody instructions.
- .gitignore — excludes keystores, key.properties, local.properties, build outputs,
  Dart/Flutter toolchain caches.
- pubspec.yaml — package bargon, version 1.0.0+1, sdk ^3.14.0, flutter >=3.50.0,
  dependencies flutter_riverpod ^2.6.1, go_router ^14.6.3, url_launcher ^6.3.1,
  uses-material-design: false, bundled fonts (Newsreader, Inter, IBMPlexMono,
  Vazirmatn, Estedad) + OFL notices, brand SVG assets.
- analysis_options.yaml — flutter_lints with no print/const/key/ordering rules.

2. Decisions I made without asking, and why

- Added url_launcher ^6.3.1 to pubspec: required by §4 to open the Telegram channel
  via intent with tg:// fallback. No alternative — channel must open outside WebView.
- Generated the keystore locally with openssl (PKCS12) because no JDK/keytool is
  available in this sandbox. apksigner accepts PKCS12 keystores. Stored as .jks per
  CI expectation.
- Hand-wrote the Android scaffold (no flutter create possible locally). Gradle
  8.4 + AGP 8.2.0 + Kotlin 1.9.22 match Flutter 3.50.1.
- No INTERNET permission in AndroidManifest.xml: §2 requires the Phase 0 APK to ship
  with none. Deep-link filters for t.me/tg are declared but no internet permission
  is granted (the channel open is handled by the platform launcher app, not the APK).
- Keystore and key.properties are NOT committed; CI decodes the keystore from
  secrets.KEYSTORE_BASE64 and writes key.properties from secrets.
- CI pins Flutter 3.50.1 exactly (never channel: stable) per §9.2.

3. Design notes

- Ink & Paper palette, type scale (11/13/15/17/20/26/34/44), geometry (8pt grid,
  20dp margins, 10dp cards/8dp buttons/4dp inputs), motion (120–220ms easeOutCubic)
  exactly as §5. Light and dark "night ink" palettes in PaperPalette.
- Brand red #D21A3E is the app identity (launcher, splash, onboarding, wordmark).
- Blue #0048B7 is the Byte Force company mark, used only in About (authorship
  credit). Never used as app identity.
- Two optical cuts of the Bargon mark: full (≥48dp, folded corner, three inner rules,
  sparkle) and small (≤32dp, two thicker rules, no sparkle, simplified fold).
- No Material components in the UI; hand-built widget layer only.
- All colours/radii/type come from Tokens; nothing hard-coded.

4. Test results

- All test files written: test/l10n_completeness_test.dart, test/engine_test.dart,
  test/tool_index_test.dart, test/numerals_test.dart, test/widget_test.dart,
  test/golden_test.dart.
- NOT RUN locally: no Flutter/Dart SDK in this sandbox (storage.googleapis.com and
  pub.dev unreachable; flutter --version fails downloading the Dart SDK).
- Label: unmeasured. These must run in CI (ci.yml) or on the client's machine
  (BUILD_LOCALLY.md).
- Golden test targets 48 goldens (EN/FA × light/dark × 3 sizes × 4 screens), well
  above the 16+ DoD minimum. Label: golden (will be produced by CI).

5. Build status

- No build was produced in this sandbox. The environment cannot produce a build:
  no Flutter SDK, no Dart SDK, no JDK, storage.googleapis.com/pub.dev unreachable,
  3.8Gi RAM no swap (Gradle would OOM). Per §1 and §9, authoring happens here,
  building happens in CI.
- CI workflows are present and pushed to the repo (android-release.yml and ci.yml).
- First CI run has NOT happened. It requires GitHub repository secrets to be
  configured: KEYSTORE_BASE64, KEYSTORE_PASSWORD, KEY_ALIAS, KEY_PASSWORD.
- Once secrets are configured, the CI run will produce: universal APK, arm64 APK,
  release AAB, SHA256SUMS.txt, apksigner cert output, aapt2 badging (permissions
  check — will confirm no INTERNET permission).

6. Known limitations

- flutter analyze / flutter test / golden tests cannot be executed locally.
- Signed APK not produced locally; awaiting CI with secrets.
- local.properties contains a placeholder flutter.sdk path (/var/tmp/bf/flutter-sdk)
  that must be set locally before building.
- The keystore file is not in the git repository (security); it exists at
  android/keys/bf-release.jks locally and must be transferred to CI secrets.
- Environment measured: 3.8Gi RAM, 0 swap, /dev/root 21G, no JDK, no Flutter,
  python3/node/npm present, github.com reachable, storage.googleapis.com/pub.dev
  unreachable.

7. Artifacts

- Repository: https://github.com/Pillow1243/PDF.git, branch arena/7fb22af6-pdf,
  commit 85a27fd (pushed).
- Keystore (not committed): android/keys/bf-release.jks — handed over separately.
- Icon proof plate: docs/goldens/brand/proof-plate.png.
- Brand proof PNGs: docs/goldens/brand/bargon-full-512.png, bargon-small-512.png,
  byteforce-512.png, mono-512.png.
- Brand SVGs: assets/brand/bargon-mark.svg, assets/brand/byteforce-mark.svg.
- All source under lib/, tools/, test/, android/, .github/workflows/.
- Docs: MATRIX.md, SIGNING.md, BUILD_LOCALLY.md, tools/colab_build.ipynb.

8. Risk for the next phase

- CI secrets (KEYSTORE_BASE64, KEYSTORE_PASSWORD, KEY_ALIAS, KEY_PASSWORD) are not
  configured. Without them, the android-release workflow cannot sign or produce
  artifacts. The client must add these secrets to the GitHub repository settings.
- No local Flutter toolchain means no local verification; all analysis, tests, and
  goldens depend on CI succeeding.
- Phase 1 (Organise & Compose: merge, split, extract, page manager, etc.) requires
  the real PdfEngine (PDFium/QPDF/Dart writer) to land; the fake engine is a Phase 0
  placeholder.

--- Reply APPROVE to begin Phase 1 ---
