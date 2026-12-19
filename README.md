# Field Visit Tracker (Offline-First)

Production-structured Flutter application enabling field sales agents to log shop visits reliably under intermittent network conditions.

## Architecture Overview
- **Core (`lib/core`)**: `AppRouter` (`auto_route`), `AppTheme`, `DateTimeExtensions`, `StringExtensions`, and `VisitValidators` (`reactive_forms`).
- **Domain (`lib/domain`)**: Standalone enums (`lib/domain/enums/sync_status.dart`, `visit_outcome.dart`) and immutable `@freezed` model (`ShopVisit`) with JSON serialization and cold-start crash recovery (`syncing` resets to `pending` on load). Zero UI imports.
- **Data (`lib/data`)**: Strict separation of `VisitLocalDataSource` (`SharedPreferences`), `VisitRemoteApi` (simulated endpoint with online/offline toggle and idempotent UUID v4 upserts), and `VisitRepository`.
- **State (`lib/presentation/providers`)**: `ChangeNotifier` + `Provider` (`VisitProvider`) managing local-first writes, today's date filtering, load-error state, sequential sync queue locking, and retry counts.
- **UI (`lib/presentation/pages`, `lib/presentation/widgets`, `lib/presentation/extensions`)**: `TodayVisitsPage` and `reactive_forms`-powered `LogVisitPage`, composed from focused widgets (`NetworkStatusSwitch`, `VisitsSummaryStrip`, `SyncStatusBadge`, `OutcomeChipSelector`, `VisitCard`, `OfflineModeBanner`, `SyncAllBanner`, `EmptyVisitsView`, `VisitsErrorView`) plus presentation-only enum style extensions.

## Verified Toolchain
- Flutter `3.50.3` (stable)
- Dart `3.14.3`

## How to Run
Generated files (`*.freezed.dart`, `*.g.dart`, `*.gr.dart`) are already checked in, so no extra setup is required to run the app:

```bash
flutter pub get
flutter run
```

*(On Windows desktop, enable Developer Mode once for plugin symlink support; Android emulator, iOS simulator, Chrome, and Edge run directly.)*

### Optional Commands
- Regenerate `freezed`, `json_serializable`, and `auto_route` files (only needed after editing models or routes):
  ```bash
  dart run build_runner build
  ```
- Run static analysis and automated tests:
  ```bash
  flutter analyze
  flutter test
  ```

## Automated Tests
- **`test/visit_sync_flow_test.dart`**: Offline persistence across simulated restart, failure retry count, idempotent UUID v4 sync on reconnect, `syncing` → `pending` crash recovery, storage load-error handling, extension formatting/validation, and `VisitValidators.nonBlank`.
- **`test/widget_smoke_test.dart`**: End-to-end UI flow verifying navigation to `LogVisitPage`, reactive form validation, outcome chip selection, saving offline, and card rendering on `TodayVisitsPage`.

## Implementation Notes
- **Flutter `3.50.3` / `reactive_forms` interop**: Flutter `3.50.3` uses `package:material_ui`, while `reactive_forms 18.x` still depends on legacy `package:flutter/material.dart` widgets. `LogVisitPage` isolates that bridge locally with `Localizations.override`, `Theme`, and `Material` so the rest of the app stays pure `material_ui`.
- **Simulated connectivity**: Use the **Online / Offline** pill toggle in the AppBar to drop signal, log visits offline, restart the app, and reconnect to watch queued items auto-sync.

## What I Would Do Next
1. **Local SQLite (`drift`)**: Replace `SharedPreferences` with `drift` for indexed date queries, partial updates, and multi-thousand visit histories.
2. **Feature-First Structure**: As features expand (auth, routes, orders, customers), reorganize from layer-first into `features/<name>/{data,domain,presentation}`.
3. **Background Sync & Backoff**: Move sync queue orchestration into a dedicated service backed by `workmanager` and `connectivity_plus` with exponential backoff and jitter.
4. **Typed Error Classification**: Distinguish permanent API failures (4xx — surface to user) from transient network errors (retry automatically), and store the last failure reason per record.
5. **Shop-Front Photo Queue & Conflict Resolution**: Attach compressed local image paths uploaded via presigned URLs before marking visits `Synced`, and track `updatedAt` timestamps for server-side merge conflicts.
