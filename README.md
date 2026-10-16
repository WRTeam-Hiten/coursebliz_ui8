# Coursebliz

A Flutter UI kit for an online-course learning app (browse and search courses, enroll, learn chapter by chapter,
track streaks, certificates and purchases) targeting Android, iOS and Web, with light/dark themes and a landscape
layout.

Live web demo: <https://coursebliz.web.app>

## Tech stack

- Flutter 3.47.x (stable) / Dart SDK `^3.12.2`
- GetX (`get`) for navigation/routing, translations and the favorites controller
- `flutter_svg` for icons and illustrations
- `firebase_core` for Firebase initialisation, and Firebase Hosting for the web demo
- `device_preview` 3 (WRTeam fork) for the web demo inside a simulated phone/tablet
- Material 3 theme with three brand palettes (`default`, `boby`, `muny`; the app ships on `boby`), light and dark,
  and Material 3 Expressive spring animations
- Google Sans Flex variable font, with Noto Naskh Arabic as the fallback for Urdu (`assets/fonts/`)
- Custom localization (`lib/core/translations/`) with `assets/languages/en.json` and `assets/languages/ur.json`; the
  chosen language is remembered with `shared_preferences`
- No backend and no API keys: every screen runs on dummy data from its feature's repository

## What's inside

22 routes (`lib/core/routes/app_routes.dart`) plus bottom sheets for the filter, billing, language, logout,
certificate, chapter and reward flows:

- **Start:** splash, onboarding, login, create account, reset link sent
- **Main tabs:** home, explore (with a five-tab filter sheet), my learning, profile. They are tabs of one screen
  (`HomeShellScreen`, route `/home`) behind a bottom bar, or a side rail on a short landscape screen, not four
  routes: picking a tab swaps it in at once and plays its entrance animations. A tab is built the first time it is
  opened and kept, so it still has its scroll position, its search and its picked list when you come back. Explore
  hides the bar while you search. The route's argument (a `HomeNavTab`) says which tab it opens on
- **Courses:** category listings, all categories, course details, course info, ratings & reviews, checkout,
  my course (chapters, assignments & quizzes, resources)
- **People:** all instructors, instructor details
- **Profile:** favorite courses, purchase history, billing details, system language (English or Urdu, which flips the
  whole app to right to left), notifications, dark mode switch
- **Engagement:** my streak and the streak celebration screen

Login, sign-up, checkout and the profile settings are display-only: the sign-in buttons go straight to Home and
nothing is sent to a server.

## Prerequisites

- Flutter SDK 3.47+ (channel stable), tested with 3.47.7. Verify with `flutter --version`
- Dart SDK `^3.12.2` (bundled with the above Flutter version)
- Git and network access to GitHub, because `device_preview` is fetched from a git repository
- Xcode (for iOS builds) with CocoaPods installed
- Android Studio / Android SDK (for Android builds)
- A configured device or simulator/emulator, or Chrome for web

## Setup

Clone the repository and install dependencies:

```bash
flutter pub get
```

The Firebase config files are already in the repository and point to the `coursebliz` Firebase project, so the app
runs as-is. To use your own project, see [Firebase](#firebase).

iOS only — install CocoaPods dependencies:

```bash
cd ios && pod install && cd ..
```

## Running the app

```bash
# List available devices
flutter devices

# Run on a connected device/simulator/emulator
flutter run

# Run on Chrome (web, inside Device Preview)
flutter run -d chrome
```

Device Preview is on for web builds only (`enabled: kIsWeb` in `lib/main.dart`); Android and iOS run as a normal
app. In the preview, the toolbar switches the simulated device and light/dark. The preview also overrides the
browser's Reduce motion setting so the animations stay on in the demo.

## Building

```bash
# Android APK
flutter build apk

# Android App Bundle
flutter build appbundle

# iOS (requires macOS + Xcode)
flutter build ios

# Web
flutter build web
```

## Deploying the web demo

`firebase.json` serves `build/web` on Firebase Hosting with a single-page-app rewrite. There is no `.firebaserc`, so
pass the project:

```bash
flutter build web --release && firebase deploy --only hosting --project coursebliz
```

## Firebase

The app calls `Firebase.initializeApp` at startup but uses no Firebase service beyond that, so there is no
authentication, database or push setup to do. To connect your own Firebase project, run
[`flutterfire configure`](https://firebase.flutter.dev/docs/cli/), which regenerates:

- `lib/firebase_options.dart`
- `android/app/google-services.json`
- `ios/Runner/GoogleService-Info.plist`

Then update the `projectId` and app ids in `firebase.json` and the `--project` flag above.

## Other useful commands

```bash
# Static analysis
flutter analyze

# Format
dart format lib
```

## Project structure

The codebase follows a feature-first structure under `lib/`:

```
lib/
├── core/            # Theme (brands, colour tokens, text theme), constants, routes (GetX), translations
├── commons/         # Shared widgets (spring animations, sheets, tabs, hairlines) and utils (screen size, springs)
├── features/        # One folder per feature (screens/, widgets/, models/, repositories/, constants/)
├── utils/           # Global utilities (number formatters)
├── firebase_options.dart
└── main.dart
assets/              # fonts/ (Google Sans Flex), images/ (SVG and PNG), languages/ (en, ur)
```

Each feature keeps its own geometry and sizes in its `constants/` folder, and its dummy data in
`repositories/data_repository.dart`.

## Customisation

| To change… | Edit |
|---|---|
| App name | the `app_name` key in `assets/languages/*.json`, `android:label` in `android/app/src/main/AndroidManifest.xml`, `CFBundleDisplayName` in `ios/Runner/Info.plist`, `<title>` in `web/index.html`, `name` / `short_name` / `description` in `web/manifest.json`, and `appName` in the `DevicePreviewToolbar` in `lib/main.dart` |
| Brand name shown in the app (splash, profile) | the `splash_brand_name` and `profile_app_name` keys in `assets/languages/*.json`, and the logos `assets/images/foxora_logo.svg` and `app_Logo.svg` |
| Package / bundle ID | `namespace` and `applicationId` in `android/app/build.gradle.kts`, `PRODUCT_BUNDLE_IDENTIFIER` in Xcode (currently `com.wrteam.coursebliz` on both; change it in Firebase too, by running `flutterfire configure` with the new ID, and make the release key in `android/key.properties` as in `android/key.properties.example`) |
| App icon / favicon | Android: `android/app/src/main/res/mipmap-*/`; iOS: `ios/Runner/Assets.xcassets/AppIcon.appiconset/`; Web: `web/favicon.png`, `web/icons/` and the colours in `web/manifest.json` |
| Colours | `lib/core/constants/app_colors.dart` (palette), `lib/core/theme/color_tokens.dart` (semantic colours per brand and light/dark), `lib/core/theme/app_brand.dart` (the brands) |
| Active brand / theme mode | `AppBrand.boby` and `themeMode` in `lib/main.dart` |
| Typography | `lib/core/theme/app_text_theme.dart`; font files in `assets/fonts/` + `pubspec.yaml` |
| Spacing, radii, icon sizes | `lib/core/constants/theme_constants.dart`; screen-specific values in each feature's `constants/` |
| Animations | `lib/core/constants/spring_constants.dart`, `lib/core/routes/spring_page_transition.dart`, and the helpers in `lib/commons/utils/` |
| Texts / add a language | `assets/languages/<code>.json`, then register it in `lib/core/translations/app_translations.dart` (English and Urdu are offered in the System Language sheet; its Apply Now switches the whole app and the choice is
remembered) |
| Routes | `lib/core/routes/app_routes.dart` and `app_pages.dart` |
| Bottom-bar tabs | the four tabs in `lib/features/home/screens/home_shell_screen.dart` (which tab is built for which `HomeNavTab`), the bar and rail items in `lib/features/home/widgets/home_nav_item.dart` |
| Images and icons | `assets/images/`, referenced through `lib/core/constants/assets_constants.dart` |
| Screen data | each feature's `repositories/data_repository.dart` (dummy data you can swap for your API) |

## Credits

Made with WRTeam.Design. Typeface: Google Sans Flex (SIL Open Font License 1.1, see
`assets/fonts/GoogleSansFlex-OFL.txt`).
