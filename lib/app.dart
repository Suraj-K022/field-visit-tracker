import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/visit_repository.dart';
import 'presentation/providers/visit_provider.dart';

class FieldVisitApp extends StatefulWidget {
  final VisitRepository repository;

  const FieldVisitApp({super.key, required this.repository});

  @override
  State<FieldVisitApp> createState() => _FieldVisitAppState();
}

class _FieldVisitAppState extends State<FieldVisitApp> {
  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<VisitProvider>(
      create: (_) => VisitProvider(repository: widget.repository)..initialize(),
      child: MaterialApp.router(
        title: 'Field Visit Tracker',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: _appRouter.config(),
      ),
    );
  }
}
