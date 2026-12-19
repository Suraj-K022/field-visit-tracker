import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/models/shop_visit.dart';

/// Contract for persisting and loading shop visits on device.
abstract class VisitLocalDataSource {
  Future<List<ShopVisit>> getAllVisits();
  Future<void> saveAllVisits(List<ShopVisit> visits);
}

/// [SharedPreferences]-backed implementation storing visits as JSON strings.
class SharedPrefsVisitLocalDataSource implements VisitLocalDataSource {
  static const String _storageKey = 'field_agent_visits_v1';

  @override
  Future<List<ShopVisit>> getAllVisits() async {
    final prefs = await SharedPreferences.getInstance();
    final rawList = prefs.getStringList(_storageKey) ?? const [];
    return rawList.map(ShopVisit.fromJsonString).toList();
  }

  @override
  Future<void> saveAllVisits(List<ShopVisit> visits) async {
    final prefs = await SharedPreferences.getInstance();
    final encodedList = visits.map((v) => v.toJsonString()).toList();
    await prefs.setStringList(_storageKey, encodedList);
  }
}
