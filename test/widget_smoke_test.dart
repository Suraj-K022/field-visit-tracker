import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:field_visit_tracker/app.dart';
import 'package:field_visit_tracker/data/local/visit_local_datasource.dart';
import 'package:field_visit_tracker/data/remote/visit_remote_api.dart';
import 'package:field_visit_tracker/data/repositories/visit_repository.dart';
import 'package:field_visit_tracker/domain/models/shop_visit.dart';

class _InMemoryLocalDataSource implements VisitLocalDataSource {
  List<ShopVisit> _store = [];

  @override
  Future<List<ShopVisit>> getAllVisits() async => List.of(_store);

  @override
  Future<void> saveAllVisits(List<ShopVisit> visits) async {
    _store = List.of(visits);
  }
}

void main() {
  testWidgets('Full UI smoke flow: open Log Visit, validate, and save offline',
      (tester) async {
    final repo = VisitRepositoryImpl(
      localDataSource: _InMemoryLocalDataSource(),
      remoteApi: FakeVisitRemoteApi(
        isOnline: false,
        simulatedLatency: Duration.zero,
      ),
    );

    await tester.pumpWidget(FieldVisitApp(repository: repo));
    await tester.pumpAndSettle();

    expect(find.text("Today's Visits"), findsOneWidget);
    expect(find.text('No visits logged yet'), findsOneWidget);

    await tester.tap(find.text('Log Visit'));
    await tester.pumpAndSettle();

    expect(find.text('Log Shop Visit'), findsOneWidget);

    await tester.enterText(find.byType(EditableText).first, 'Verma Store');
    await tester.tap(find.text('Follow-up Needed'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save Visit'));
    await tester.pumpAndSettle();

    expect(find.text("Today's Visits"), findsOneWidget);
    expect(find.text('Verma Store'), findsOneWidget);
    expect(find.text('Follow-up Needed'), findsOneWidget);
  });
}
