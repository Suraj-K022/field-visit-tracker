import 'package:material_ui/material_ui.dart';
import 'app.dart';
import 'data/local/visit_local_datasource.dart';
import 'data/remote/visit_remote_api.dart';
import 'data/repositories/visit_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final repository = VisitRepositoryImpl(
    localDataSource: SharedPrefsVisitLocalDataSource(),
    remoteApi: FakeVisitRemoteApi(isOnline: true),
  );

  runApp(FieldVisitApp(repository: repository));
}
