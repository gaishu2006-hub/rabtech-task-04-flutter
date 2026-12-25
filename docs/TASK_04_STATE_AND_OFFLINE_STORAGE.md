# RabTech Task 04 — State Management & Offline SQLite / Hive Storage

## Task coverage

| Requirement | Implementation |
|---|---|
| Predictable global state | `Provider` + `ChangeNotifier` |
| User preferences | Dark-mode and offline-demo preferences in Hive |
| Favorites | Dedicated Hive box; add/remove and reactive UI |
| Cart | Dedicated Hive box; add/remove and reactive UI |
| Authentication token state | `flutter_secure_storage`; read, save and clear methods |
| Local offline persistence | Hive boxes for preferences, cached content, cart and favorites |
| UI updates | Provider `watch` / `read` rebuilds state consumers |
| Offline read | Home and detail content are read from the local Hive cache |

## Architecture

- `lib/state/app_state.dart`: application state, Hive persistence and secure token methods.
- `lib/main.dart`: initializes Hive before rendering and injects `AppState` using Provider.
- `lib/screens/home_screen.dart`: displays locally cached items and favorite controls.
- `lib/screens/details_screen.dart`: displays cached details and cart/favorite actions.
- `lib/screens/profile_screen.dart`: preference controls and local state summary.

Hive is used instead of SQLite because this project already has a Flutter Web target. Hive supports Flutter mobile and web without requiring a separate web database implementation.

## Dependencies

- `provider`: state propagation and reactive UI.
- `hive_flutter`: local key-value persistence on supported Flutter targets.
- `flutter_secure_storage`: platform secure storage for access tokens. Do not place real credentials in a normal Hive box.

## Run

From the project root:

```bash
flutter pub get
flutter run
```

For Chrome:

```bash
flutter run -d chrome
```

## Manual offline test procedure

1. Launch once with internet access so the local boxes are created and sample content is cached.
2. Open Profile and switch Dark mode on.
3. Return Home and favorite one category/item.
4. Open Details and add the featured item to the cart.
5. Close the app completely.
6. Enable Airplane mode on the Android device.
7. Relaunch the app. The Home feed should render from Hive without a network request.
8. Check that dark mode, favorites and cart counts are retained.
9. Toggle a favorite while offline, close and relaunch, and confirm the change remains.
10. Turn Airplane mode off. Confirm the local data remains available.

This task slice has no remote API endpoint. The offline test verifies local cached reads and local mutations, not server synchronization. Record the actual phone model, Android version and results in `DEVICE_TEST_MATRIX.md`.

## Authentication security

The token methods use `flutter_secure_storage`, which delegates storage to platform-secure facilities. Never store production access/refresh tokens in ordinary Hive preferences. Token issuance, refresh, expiry and revocation must be implemented with the actual backend/API contract.

## Limitations and next integration point

- The sample content is seeded locally. Replace or supplement it with API responses by calling `cacheItems(responseItems)` after a successful fetch.
- A connectivity plugin can be added when the backend endpoint and desired network-state UX are defined. The current offline-demo switch is a manual test control, not automatic network detection.
- Hive persistence is asynchronous. Mutations complete their local write before notifying listening widgets.
