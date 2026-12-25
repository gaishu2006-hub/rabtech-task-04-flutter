# RabTech Task 04 — State Management & Offline-First Flutter App

A Flutter application demonstrating responsive navigation, Provider-based global state, local persistence with Hive, cached content, favorites, cart actions, user preferences, and secure access-token storage.

## Screenshots

The screenshots below were captured from the running Chrome web app on 25 December 2026.

### Discover / favorites

![Discover screen](screenshots/discover_screen.webp)

### Home feed and cached content

![Home screen](screenshots/home_screen.webp)

### Item details and cart actions

![Details screen](screenshots/details_screen.webp)

### Profile, preferences, and local state summary

![Profile screen](screenshots/profile_screen.webp)

## Features

- Onboarding flow and responsive Home, Details, and Profile navigation.
- Provider + `ChangeNotifier` for shared application state and reactive UI updates.
- Hive persistence for preferences, cached content, favorites, and cart items.
- Locally cached sample content available without fetching from a remote API.
- Light/dark theme preference and offline-demo preference.
- Secure access-token read, save, and clear methods using `flutter_secure_storage`.
- Search over cached ideas and item detail actions.
- Automated state tests in `test/app_state_test.dart`.

## Technology stack

- Flutter / Dart
- Provider
- Hive / `hive_flutter`
- `flutter_secure_storage`
- Flutter Test

## Project structure

```text
lib/
├── main.dart
├── screens/
│   ├── app_shell.dart
│   ├── onboarding_screen.dart
│   ├── home_screen.dart
│   ├── details_screen.dart
│   └── profile_screen.dart
├── state/
│   └── app_state.dart
└── theme/
    └── app_theme.dart

docs/
├── TASK_04_STATE_AND_OFFLINE_STORAGE.md
└── DEVICE_TEST_MATRIX.md
screenshots/
├── discover_screen.webp
├── home_screen.webp
├── details_screen.webp
└── profile_screen.webp

test/
└── app_state_test.dart
```

## Requirements

- Flutter SDK compatible with the Dart constraint in `pubspec.yaml`.
- Chrome for the web run instructions below, or an Android device/emulator for Android testing.

## Setup and run

Run commands from the folder containing `pubspec.yaml`:

```bash
flutter pub get
```

### Run in Chrome

If the project does not yet contain the web platform folder, generate it once:

```bash
flutter create . --platforms web
```

Then run:

```bash
flutter run -d chrome
```

### Run on Android

Connect an Android phone with USB debugging enabled, confirm it appears in `flutter devices`, then run:

```bash
flutter run
```

## Verification performed

The project owner reported the following successful checks on Chrome:

- `flutter pub get` completed successfully.
- `flutter test` completed with all tests passing (4 tests).
- `flutter run -d chrome` launched the application successfully.
- Onboarding/navigation, Home feed, Details, favorites, cart, theme preference, profile preference, and browser-refresh persistence checks were reported as working.
- Screenshots of Discover, Home, Details, and Profile are included in `screenshots/`.

`flutter analyze` completed with seven informational deprecation notices for `package:flutter/material.dart`; no analyzer errors were reported. Review the notices against the Flutter SDK version used by the target environment before making framework migration changes.

See [docs/DEVICE_TEST_MATRIX.md](docs/DEVICE_TEST_MATRIX.md) for the verification boundary and tests still requiring a physical Android device.

## Task 04 implementation notes

See [docs/TASK_04_STATE_AND_OFFLINE_STORAGE.md](docs/TASK_04_STATE_AND_OFFLINE_STORAGE.md) for the state architecture, persistence choices, manual offline procedure, and current limitations.

## Security note

The project provides secure-storage methods for access tokens, but it does not implement a complete authentication backend or token lifecycle. Do not use real credentials until those API flows are integrated and tested.
