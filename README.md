# Foxora

A Flutter UI kit for an online-course learning app: browse and search courses, enroll and check out, learn chapter by
chapter, take assignments and quizzes, keep a streak, earn certificates and manage a profile. It runs on Android, iOS
and the web, in light and dark mode, in English and Urdu (right to left), on phones, tablets and in landscape.

**Full documentation:** open [`Documentation/index.html`](Documentation/index.html) in any browser (it works offline).
It covers installation step by step, building releases, customising the app, the architecture, connecting a backend,
screenshots, credits and licenses.

## Tech stack

- Flutter 3.47.x (stable; built and tested with 3.47.5) / Dart SDK `^3.12.2`
- State: `StatefulWidget` + `setState` per screen; shared state in singleton services with a `ValueNotifier`
  (e.g. `FavoritesService`)
- GetX (`get`) only for routing, translations and theme mode
- `flutter_svg` for icons and illustrations
- `shared_preferences` to remember the chosen language and theme
- `device_preview` (WRTeam fork, a git dependency) to show the web build inside a phone frame; Android and iOS run as a
  normal app
- `flutter_localizations` for right-to-left layout and Material strings in Urdu
- Material 3 theme built from design tokens, with three brand palettes (`AppBrand.defaultBrand`, `boby`, `muny`; the
  app ships on `boby`, `AppBrand.shipped`) and spring animations
- Google Sans Flex, with Noto Naskh Arabic as the fallback for Urdu (both SIL OFL 1.1, in `assets/fonts/`)
- No backend, no third-party service and no API keys: every screen loads demo data from a repository (each feature's
  `repositories/` and `lib/core/data/`) with a simulated delay (`AppDelays.network`)

## What's inside

22 routes (`lib/core/routes/app_routes.dart`) plus 9 bottom sheets (filter, forgot password, billing details,
certificates, chapters, assignment submission, streak reward, language, logout):

- **Start:** splash, onboarding, login, create account, reset link sent
- **Main tabs:** Home, Explore, My Learning, Profile, as tabs of one screen (route `/home`) behind a bottom bar, or a
  side rail on a short landscape screen
- **Courses:** category courses, all categories, course details, course info, ratings & reviews, checkout, my course
  (video, chapters, discussion), assignments & quizzes, resources
- **Instructors:** all instructors, instructor details
- **Profile:** favorite courses, notifications, purchase history, billing details, system language, dark mode switch
- **Engagement:** my streak, streak celebration

Simulated in the template: login accepts any email address and any password, sign-up accepts any valid details, social
login and Skip For Now go straight to Home, and password reset, payments (slide to pay), video playback (preview image),
downloads, sharing, certificates and notifications are demo flows. Buttons that need a backend show a "This is a demo"
message. Favorites are kept in memory while the app runs.

## Requirements

- Flutter SDK 3.47+ (stable channel). Check with `flutter --version`
- Dart SDK `^3.12.2` (bundled with Flutter)
- Android Studio or VS Code with the Flutter plugin; the Android SDK for Android builds (compile and target SDK 36)
- A Mac with Xcode and CocoaPods for iOS builds (iOS 13.0+)
- Git and access to GitHub, because `device_preview` is fetched from a git repository

## Getting started

```bash
flutter pub get

# iOS only (macOS)
cd ios && pod install && cd ..

flutter devices          # list emulators, phones and browsers
flutter run              # run on the selected device
flutter run -d chrome    # run on the web, inside Device Preview
```

## Building

```bash
flutter build apk --release         # Android APK
flutter build appbundle --release   # Android App Bundle (Google Play)
flutter build ipa --release         # iOS (macOS + Xcode)
flutter build web --release         # Web, output in build/web
```

Release signing on Android reads `android/key.properties` (copy `android/key.properties.example` and fill it in). Without
that file, release builds fall back to the debug key so they still build.

The web build can optionally be hosted on Firebase Hosting with the included `firebase.json` (the app itself uses no
Firebase): `firebase deploy --only hosting --project <your-firebase-project-id>`.

## Project structure

```
lib/
├── main.dart        # bootstrap: Device Preview (web), translations, theme mode, runApp
├── app.dart         # GetMaterialApp: themes, locales, routes
├── core/
│   ├── config/      # app_config.dart (version shown in the app)
│   ├── constants/   # app_strings, app_assets, category_ids, course_ids, spring_constants
│   ├── data/        # shared repositories and services (course catalogue, course and instructor details,
│   │                #   billing, favorites, app_delays) + models/
│   ├── localization/# app_translations.dart
│   ├── routes/      # app_routes, app_pages, app_navigator, home_nav_tab, transitions
│   └── theme/       # app_palette, app_color_scheme, app_colors_extension, app_text_theme, app_spacing,
│                    #   app_layout, app_motion, app_shadows, app_svg_colors, app_brand, app_theme,
│                    #   app_theme_controller
├── commons/widgets/ # 81 shared App* widgets + widgets.dart barrel
├── features/        # one folder per feature: screens/, widgets/, models/, repositories/, constants/
└── utils/           # extensions/ (context.colors, context.appColors, context.text), formatters,
                     #   validators, tap_feedback, spring and layout helpers
test/                # helpers/ (pump_app, test_routes), layout_test, widget_test, screenshots/
assets/              # fonts/, images/, languages/ (en.json, ur.json)
design/logo/         # foxora_logo.svg
Documentation/       # offline buyer documentation (index.html + screenshots/)
```

## Customisation (quick reference)

| To change… | Edit |
|---|---|
| App name | `android:label` in `android/app/src/main/AndroidManifest.xml`, `CFBundleDisplayName` / `CFBundleName` in `ios/Runner/Info.plist`, `<title>` and meta tags in `web/index.html`, `web/manifest.json`, the `splash_brand_name` and `profile_app_name` keys in `assets/languages/*.json`, and `appName` in `DevicePreviewToolbar` in `lib/main.dart` |
| Package id / bundle id | `namespace` and `applicationId` in `android/app/build.gradle.kts` (and move `android/app/src/main/kotlin/com/wrteam/foxora/MainActivity.kt` to the matching folder), `PRODUCT_BUNDLE_IDENTIFIER` in Xcode (currently `com.wrteam.foxora`) |
| Colors / brand | `lib/core/theme/app_palette.dart`, `lib/core/theme/app_color_scheme.dart`, `lib/core/theme/app_brand.dart` (`AppBrand.shipped`); the two `AppTheme` calls in `lib/app.dart` |
| Fonts | `assets/fonts/`, `pubspec.yaml`, `lib/core/theme/app_text_theme.dart` (`fontFamily`, `fallbackFontFamily`) |
| Spacing, radii, icon sizes | `lib/core/theme/app_spacing.dart` |
| Texts | `assets/languages/<code>.json`, keys in `lib/core/constants/app_strings.dart` |
| Add a language | a new `assets/languages/<code>.json`, `supportedLocales` and `load()` in `lib/core/localization/app_translations.dart`, `SystemLanguage.supported` in `lib/features/system_language/models/system_language.dart` |
| Version shown in the app | `lib/core/config/app_config.dart` (keep in step with `version:` in `pubspec.yaml`) |
| Default theme mode | `lib/core/theme/app_theme_controller.dart` |
| Demo data | each feature's `repositories/` and `lib/core/data/` |

Logo, launcher icons, splash screen and connecting a real API are described in `Documentation/index.html`.

## Quality checks

```bash
flutter analyze     # very_good_analysis rules: No issues found!
flutter test        # opens every screen and sheet on 4 test devices (phone; small phone, dark,
                    #   Urdu, 1.3x text; tablet; landscape phone)
dart format lib test

# Regenerate the documentation screenshots (into test/screenshots/goldens/)
flutter test test/screenshots --update-goldens --dart-define=SCREENSHOTS=true
```

## Credits

Designed and built by WRTeam. Packages: `get` (MIT), `flutter_svg` (MIT), `shared_preferences` (BSD-3-Clause),
`device_preview` (MIT, web demo only), Flutter SDK incl. `flutter_localizations`, `flutter_web_plugins` and
`flutter_test` (BSD-3-Clause), `very_good_analysis` (MIT, development only). Fonts: Google Sans Flex and Noto Naskh
Arabic (SIL Open Font License 1.1, see `assets/fonts/`). Images, icons and illustrations by WRTeam for this item;
payment brand logos are trademarks of their owners.
