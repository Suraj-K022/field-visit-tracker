import 'package:material_ui/material_ui.dart';

/// Action banner displayed when online with pending or failed visits to sync.
class SyncAllBanner extends StatelessWidget {
  final int unsyncedCount;
  final bool isSyncing;
  final VoidCallback onSyncAll;

  const SyncAllBanner({
    super.key,
    required this.unsyncedCount,
    required this.isSyncing,
    required this.onSyncAll,
  });

  @override
  Widget build(BuildContext context) {
    final label = unsyncedCount == 1 ? 'visit' : 'visits';

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(14, 10, 14, 0),
      padding: const EdgeInsets.fromLTRB(14, 8, 8, 8),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFBFDBFE)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.cloud_upload_outlined,
            size: 18,
            color: Color(0xFF1D4ED8),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              isSyncing
                  ? 'Syncing $unsyncedCount $label...'
                  : '$unsyncedCount $label ready to sync.',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E3A8A),
              ),
            ),
          ),
          TextButton(
            onPressed: isSyncing ? null : onSyncAll,
            child: isSyncing
                ? const SizedBox(
                    width: 15,
                    height: 15,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text(
                    'SYNC ALL',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
          ),
        ],
      ),
    );
  }
}
