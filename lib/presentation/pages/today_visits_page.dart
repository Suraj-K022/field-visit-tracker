import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../../core/extensions/date_time_extensions.dart';
import '../../core/router/app_router.dart';
import '../providers/visit_provider.dart';
import '../widgets/empty_visits_view.dart';
import '../widgets/network_status_switch.dart';
import '../widgets/offline_mode_banner.dart';
import '../widgets/sync_all_banner.dart';
import '../widgets/visit_card.dart';
import '../widgets/visits_error_view.dart';
import '../widgets/visits_summary_strip.dart';

/// Primary screen displaying visits logged on today's local calendar date.
@RoutePage()
class TodayVisitsPage extends StatelessWidget {
  const TodayVisitsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<VisitProvider>();
    final visits = provider.todaysVisits;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Today's Visits",
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
            ),
            Text(
              DateTime.now().formattedDate,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF64748B),
              ),
            ),
          ],
        ),
        actions: const [NetworkStatusSwitch()],
      ),
      body: Column(
        children: [
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            child: Column(
              children: [
                if (!provider.isOnline) const OfflineModeBanner(),
                if (provider.isOnline && provider.unsyncedCount > 0)
                  SyncAllBanner(
                    unsyncedCount: provider.unsyncedCount,
                    isSyncing: provider.isBatchSyncing,
                    onSyncAll: () =>
                        context.read<VisitProvider>().syncAllPending(),
                  ),
              ],
            ),
          ),
          if (provider.isInitialized &&
              provider.loadError == null &&
              visits.isNotEmpty)
            VisitsSummaryStrip(
              total: visits.length,
              synced: provider.syncedCount,
              unsynced: provider.unsyncedCount,
            ),
          Expanded(
            child: !provider.isInitialized
                ? const Center(child: CircularProgressIndicator())
                : provider.loadError != null
                    ? VisitsErrorView(
                        message: provider.loadError!,
                        onRetry: () =>
                            context.read<VisitProvider>().initialize(),
                      )
                    : visits.isEmpty
                        ? const EmptyVisitsView()
                        : ListView.separated(
                            // Extra bottom padding keeps the last card clear of the FAB.
                            padding: const EdgeInsets.fromLTRB(14, 12, 14, 96),
                            itemCount: visits.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final visit = visits[index];
                              return VisitCard(
                                visit: visit,
                                onRetry: () => context
                                    .read<VisitProvider>()
                                    .retryVisit(visit.id),
                              );
                            },
                          ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.router.push(const LogVisitRoute()),
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Log Visit',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
