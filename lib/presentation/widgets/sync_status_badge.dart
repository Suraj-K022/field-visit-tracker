import 'package:material_ui/material_ui.dart';
import '../../domain/enums/sync_status.dart';
import '../extensions/sync_status_ui_extensions.dart';

/// Color-coded pill badge reflecting a visit's current [SyncStatus].
class SyncStatusBadge extends StatelessWidget {
  final SyncStatus status;

  const SyncStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final color = status.color;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (status == SyncStatus.syncing)
            SizedBox(
              width: 11,
              height: 11,
              child: CircularProgressIndicator(
                strokeWidth: 1.8,
                color: color.shade800,
              ),
            )
          else
            Icon(status.icon, size: 12, color: color.shade800),
          const SizedBox(width: 5),
          Text(
            status.badgeLabel,
            style: TextStyle(
              color: color.shade800,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
