import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:field_visit_tracker/core/extensions/date_time_extensions.dart';
import 'package:field_visit_tracker/core/extensions/string_extensions.dart';
import 'package:field_visit_tracker/core/validators/visit_validators.dart';
import 'package:field_visit_tracker/data/local/visit_local_datasource.dart';
import 'package:field_visit_tracker/data/remote/visit_remote_api.dart';
import 'package:field_visit_tracker/data/repositories/visit_repository.dart';
import 'package:field_visit_tracker/domain/enums/sync_status.dart';
import 'package:field_visit_tracker/domain/enums/visit_outcome.dart';
import 'package:field_visit_tracker/domain/models/shop_visit.dart';
import 'package:field_visit_tracker/presentation/providers/visit_provider.dart';

class InMemoryVisitLocalDataSource implements VisitLocalDataSource {
  List<ShopVisit> _store = [];

  @override
  Future<List<ShopVisit>> getAllVisits() async => List.of(_store);

  @override
  Future<void> saveAllVisits(List<ShopVisit> visits) async {
    _store = List.of(visits);
  }
}

class FailingVisitLocalDataSource implements VisitLocalDataSource {
  @override
  Future<List<ShopVisit>> getAllVisits() async {
    throw Exception('Disk read error');
  }

  @override
  Future<void> saveAllVisits(List<ShopVisit> visits) async {}
}

void main() {
  test('Offline visit persists across restart and auto-syncs when online',
      () async {
    final localDs = InMemoryVisitLocalDataSource();
    final remoteApi = FakeVisitRemoteApi(
      isOnline: false,
      simulatedLatency: Duration.zero,
    );
    final repo = VisitRepositoryImpl(
      localDataSource: localDs,
      remoteApi: remoteApi,
    );

    final provider = VisitProvider(repository: repo);
    await provider.initialize();

    await provider.logVisit(
      shopName: 'Apex Mart',
      outcome: VisitOutcome.orderPlaced,
      note: '10 boxes billed',
    );

    expect(provider.todaysVisits.length, 1);
    expect(provider.todaysVisits.first.syncStatus, SyncStatus.failed);
    expect(provider.todaysVisits.first.retryCount, 1);
    expect(remoteApi.serverReceivedIds, isEmpty);

    // Simulate cold app restart with a fresh VisitProvider instance.
    final restartedProvider = VisitProvider(repository: repo);
    await restartedProvider.initialize();

    expect(restartedProvider.todaysVisits.length, 1);
    expect(restartedProvider.todaysVisits.first.shopName, 'Apex Mart');
    expect(restartedProvider.todaysVisits.first.syncStatus, SyncStatus.failed);

    // Toggle connectivity back online and verify idempotent sync.
    await restartedProvider.toggleOnlineStatus(true);

    expect(restartedProvider.todaysVisits.first.syncStatus, SyncStatus.synced);
    expect(remoteApi.serverReceivedIds.length, 1);
    expect(
      remoteApi.serverReceivedIds
          .contains(restartedProvider.todaysVisits.first.id),
      isTrue,
    );
  });

  test('Crash recovery resets persisted syncing state to pending on load', () {
    final crashedVisit = ShopVisit(
      id: 'test-uuid-123',
      shopName: 'Metro Traders',
      outcome: VisitOutcome.followUp,
      note: 'Check stock tomorrow',
      createdAt: DateTime.now(),
      syncStatus: SyncStatus.syncing,
    );

    final jsonStr = crashedVisit.toJsonString();
    final restored = ShopVisit.fromJsonString(jsonStr);

    expect(restored.syncStatus, SyncStatus.pending);
  });

  test('Initialization surfaces a load error when local storage fails',
      () async {
    final repo = VisitRepositoryImpl(
      localDataSource: FailingVisitLocalDataSource(),
      remoteApi: FakeVisitRemoteApi(simulatedLatency: Duration.zero),
    );
    final provider = VisitProvider(repository: repo);

    await provider.initialize();

    expect(provider.isInitialized, isTrue);
    expect(provider.loadError, isNotNull);
    expect(provider.todaysVisits, isEmpty);
  });

  test('DateTime and String extensions format and validate correctly', () {
    final morning = DateTime(2026, 12, 19, 9, 5);
    final evening = DateTime(2026, 12, 19, 21, 30);
    final nextDay = DateTime(2026, 12, 20, 9, 5);

    expect(morning.formattedTime, '09:05');
    expect(morning.formattedDate, 'Sat, 19 Dec 2026');
    expect(morning.isSameLocalDay(evening), isTrue);
    expect(morning.isSameLocalDay(nextDay), isFalse);

    String? empty;
    expect(empty.isNullOrBlank, isTrue);
    expect('   '.isNullOrBlank, isTrue);
    expect('  Apex Mart  '.isNullOrBlank, isFalse);
    expect('  Apex Mart  '.normalized, 'Apex Mart');
  });

  test('VisitValidators.nonBlank rejects blank input and accepts valid names',
      () {
    final control = FormControl<String>(
      value: '   ',
      validators: [VisitValidators.nonBlank],
    );

    expect(control.valid, isFalse);
    expect(control.hasError(VisitValidators.nonBlankKey), isTrue);

    control.value = 'Verma General Store';
    expect(control.valid, isTrue);
    control.dispose();
  });
}
