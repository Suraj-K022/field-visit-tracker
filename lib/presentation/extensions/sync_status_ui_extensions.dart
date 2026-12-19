import 'package:material_ui/material_ui.dart';
import '../../domain/enums/sync_status.dart';

/// Presentation-only visual styling for [SyncStatus].
///
/// Kept in the presentation layer so `lib/domain/` stays free of UI imports.
extension SyncStatusUiExtensions on SyncStatus {
  String get badgeLabel => switch (this) {
        SyncStatus.pending => 'Pending',
        SyncStatus.syncing => 'Syncing...',
        SyncStatus.synced => 'Synced',
        SyncStatus.failed => 'Failed',
      };

  MaterialColor get color => switch (this) {
        SyncStatus.pending => Colors.orange,
        SyncStatus.syncing => Colors.blue,
        SyncStatus.synced => Colors.green,
        SyncStatus.failed => Colors.red,
      };

  IconData get icon => switch (this) {
        SyncStatus.pending => Icons.schedule_rounded,
        SyncStatus.syncing => Icons.sync_rounded,
        SyncStatus.synced => Icons.cloud_done_rounded,
        SyncStatus.failed => Icons.error_outline_rounded,
      };
}
