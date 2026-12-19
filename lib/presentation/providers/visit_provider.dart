import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../../core/extensions/date_time_extensions.dart';
import '../../core/extensions/string_extensions.dart';
import '../../data/repositories/visit_repository.dart';
import '../../domain/enums/sync_status.dart';
import '../../domain/enums/visit_outcome.dart';
import '../../domain/models/shop_visit.dart';

/// Holds visit state, filters today's records, and orchestrates offline-first
/// persistence and sequential remote sync retries.
class VisitProvider extends ChangeNotifier {
  final VisitRepository _repository;
  final Uuid _uuid;

  List<ShopVisit> _allVisits = [];
  bool _isInitialized = false;
  bool _isBatchSyncing = false;
  String? _loadError;

  VisitProvider({
    required this._repository,
    Uuid? uuid,
  }) : _uuid = uuid ?? const Uuid();

  bool get isInitialized => _isInitialized;
  bool get isOnline => _repository.isOnline;
  bool get isBatchSyncing => _isBatchSyncing;
  String? get loadError => _loadError;

  /// Returns only visits logged on today's local date, sorted newest first.
  List<ShopVisit> get todaysVisits {
    final filtered = _allVisits.where((v) => v.createdAt.isToday).toList();
    filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return List.unmodifiable(filtered);
  }

  /// Count of today's visits confirmed synced to the remote API.
  int get syncedCount =>
      todaysVisits.where((v) => v.syncStatus == SyncStatus.synced).length;

  /// Count of today's visits that still need to be uploaded.
  int get unsyncedCount => todaysVisits
      .where(
        (v) =>
            v.syncStatus == SyncStatus.pending ||
            v.syncStatus == SyncStatus.failed,
      )
      .length;

  /// Loads persisted visits from local storage and flushes pending items if online.
  Future<void> initialize() async {
    _loadError = null;
    try {
      _allVisits = await _repository.loadLocalVisits();
    } catch (_) {
      _loadError = 'Could not load saved visits. Please try again.';
    } finally {
      _isInitialized = true;
      notifyListeners();
    }

    if (_loadError == null && isOnline) {
      await syncAllPending();
    }
  }

  /// Updates simulated connectivity and automatically flushes the queue when online.
  Future<void> toggleOnlineStatus(bool online) async {
    _repository.setOnlineStatus(online);
    notifyListeners();
    if (online) {
      await syncAllPending();
    }
  }

  /// Saves the visit locally first so data is never lost, then attempts upload.
  Future<void> logVisit({
    required String shopName,
    required VisitOutcome outcome,
    required String note,
  }) async {
    final newVisit = ShopVisit(
      id: _uuid.v4(),
      shopName: shopName.normalized,
      outcome: outcome,
      note: note.normalized,
      createdAt: DateTime.now(),
      syncStatus: SyncStatus.pending,
    );

    _allVisits = [newVisit, ..._allVisits];
    await _repository.persistLocalVisits(_allVisits);
    notifyListeners();

    await _syncSingleVisit(newVisit.id);
  }

  /// Retries uploading a single previously failed visit.
  Future<void> retryVisit(String visitId) async {
    await _syncSingleVisit(visitId);
  }

  /// Sequentially uploads all `pending` and `failed` visits while guarding
  /// against overlapping batch runs.
  Future<void> syncAllPending() async {
    if (_isBatchSyncing) return;
    _isBatchSyncing = true;
    notifyListeners();

    try {
      // Snapshot IDs upfront so list updates during awaits don't break iteration.
      final candidateIds = _allVisits
          .where(
            (v) =>
                v.syncStatus == SyncStatus.pending ||
                v.syncStatus == SyncStatus.failed,
          )
          .map((v) => v.id)
          .toList();

      for (final id in candidateIds) {
        await _syncSingleVisit(id);
      }
    } finally {
      _isBatchSyncing = false;
      notifyListeners();
    }
  }

  Future<void> _syncSingleVisit(String visitId) async {
    final index = _allVisits.indexWhere((v) => v.id == visitId);
    if (index == -1) return;

    final current = _allVisits[index];
    if (current.syncStatus == SyncStatus.synced ||
        current.syncStatus == SyncStatus.syncing) {
      return;
    }

    // Persist `syncing` before calling remote so a crash mid-flight can recover.
    final syncingVisit = current.copyWith(syncStatus: SyncStatus.syncing);
    _allVisits[index] = syncingVisit;
    await _repository.persistLocalVisits(_allVisits);
    notifyListeners();

    try {
      await _repository.uploadVisit(syncingVisit);
      final updatedIdx = _allVisits.indexWhere((v) => v.id == visitId);
      if (updatedIdx != -1) {
        _allVisits[updatedIdx] = _allVisits[updatedIdx].copyWith(
          syncStatus: SyncStatus.synced,
        );
        await _repository.persistLocalVisits(_allVisits);
      }
    } catch (_) {
      final failedIdx = _allVisits.indexWhere((v) => v.id == visitId);
      if (failedIdx != -1) {
        final target = _allVisits[failedIdx];
        _allVisits[failedIdx] = target.copyWith(
          syncStatus: SyncStatus.failed,
          retryCount: target.retryCount + 1,
        );
        await _repository.persistLocalVisits(_allVisits);
      }
    }

    notifyListeners();
  }
}
