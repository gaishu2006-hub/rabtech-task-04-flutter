# Device Test Matrix — RabTech Task 04

**Test evidence date:** 25 December 2026  
**Verified target:** Chrome web app on Windows  
**Important:** Chrome verification does not substitute for physical Android testing. Do not mark Android-only tests as passed until they have been performed on the target phone.

## Chrome / web verification

| Test | Steps / evidence | Expected result | Status |
|---|---|---|---|
| Dependency resolution | Run `flutter pub get` from project root | Packages resolve successfully | **Passed** |
| Automated state tests | Run `flutter test` | Test suite completes successfully | **Passed — 4 tests** |
| Web launch | Run `flutter run -d chrome` | App opens in Chrome | **Passed** |
| Onboarding and navigation | Navigate between Home, Details, and Profile | Screens open and navigation remains usable | **Passed — user confirmed** |
| Cached Home feed | Open Home and view cached ideas/search | Cached content appears | **Passed — screenshot included** |
| Details actions | Open an item and use favorite/cart controls | Controls update the item state | **Passed — screenshot included** |
| Favorites and cart counts | Add a favorite and cart item; inspect summary | Counts reflect the selected items | **Passed — screenshot shows 1 favorite and 1 cart item** |
| Theme preference | Switch between dark and light themes | Theme changes in the UI | **Passed — dark and light screenshots included** |
| Profile summary | Open Profile and inspect local state counts/cache | Preference and local-state summary appears | **Passed — screenshot included** |
| Browser refresh persistence | Refresh the web app and re-check saved state | Persisted values remain available | **Passed — user confirmed** |
| Static analysis | Run `flutter analyze` | No analyzer errors | **Completed — 7 informational deprecation notices** |

## Screenshot evidence

| File | Screen / evidence |
|---|---|
| `../screenshots/discover_screen.webp` | Discover screen; dark theme and a selected favorite |
| `../screenshots/home_screen.webp` | Home feed with cached-content message and search field |
| `../screenshots/details_screen.webp` | Item details with favorite and cart actions |
| `../screenshots/profile_screen.webp` | Profile, theme/offline-demo switches, favorite/cart/cache counts |

## Android physical-device tests — pending

| Test | Steps | Expected result | Status |
|---|---|---|---|
| Android installation and launch | Connect phone, confirm with `flutter devices`, run `flutter run` | App installs and launches | Not yet verified |
| Narrow phone viewport | Test approximately 360–390 logical px width | No overflow or clipped controls | Not yet verified on Android |
| Airplane-mode relaunch | Populate cache, close app, enable Airplane mode, relaunch | Cached feed/details remain readable | Not yet verified on Android |
| Offline favorite mutation | Change a favorite while offline, close and relaunch | Local change remains saved | Not yet verified on Android |
| Offline cart persistence | Change cart while offline, close and relaunch | Cart state remains saved | Not yet verified on Android |
| Android theme persistence | Change theme, close and relaunch | Selected theme remains saved | Not yet verified on Android |
| Secure token clear | Exercise clear-session action on target platform | Stored token is deleted | Not yet verified on Android |
| Tablet viewport | Test around 768 logical px width | Layout and navigation remain usable | Not yet verified |

## Environment record

- Host OS: Windows 10.0.26300.10251 (from Flutter device output)
- Browser: Google Chrome 159.0.8154.108 (from Flutter device output)
- Flutter version: Record with `flutter --version` before final submission
- Android device model / Android version: Pending physical-device test
- Test date: 25 December 2026

## Commands

Run from the project root (the directory containing `pubspec.yaml`):

```bash
flutter doctor
flutter pub get
flutter devices
flutter test
flutter analyze
```

For Chrome:

```bash
flutter create . --platforms web
flutter run -d chrome
flutter build web
```

For Android, connect the device and run:

```bash
flutter run
```

## Test scope note

This task uses Hive for local persistence and seeded sample content. The offline procedure validates local cached reads and local mutations; this project slice does not include a remote API endpoint or server synchronization. The Profile screen's offline-demo switch is a manual demonstration preference, not automatic connectivity detection.
