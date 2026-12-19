import '../../domain/models/shop_visit.dart';
import '../local/visit_local_datasource.dart';
import '../remote/visit_remote_api.dart';

/// Coordinates local persistence and remote uploads behind one boundary.
abstract class VisitRepository {
  bool get isOnline;
  void setOnlineStatus(bool online);
  Future<List<ShopVisit>> loadLocalVisits();
  Future<void> persistLocalVisits(List<ShopVisit> visits);
  Future<void> uploadVisit(ShopVisit visit);
}

/// Default [VisitRepository] backed by a [VisitLocalDataSource] and [VisitRemoteApi].
class VisitRepositoryImpl implements VisitRepository {
  final VisitLocalDataSource localDataSource;
  final VisitRemoteApi remoteApi;

  VisitRepositoryImpl({
    required this.localDataSource,
    required this.remoteApi,
  });

  @override
  bool get isOnline => remoteApi.isOnline;

  @override
  void setOnlineStatus(bool online) {
    remoteApi.isOnline = online;
  }

  @override
  Future<List<ShopVisit>> loadLocalVisits() => localDataSource.getAllVisits();

  @override
  Future<void> persistLocalVisits(List<ShopVisit> visits) =>
      localDataSource.saveAllVisits(visits);

  @override
  Future<void> uploadVisit(ShopVisit visit) => remoteApi.syncVisit(visit);
}
