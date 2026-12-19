import 'package:auto_route/auto_route.dart';
import '../../presentation/pages/log_visit_page.dart';
import '../../presentation/pages/today_visits_page.dart';

part 'app_router.gr.dart';

/// Application route table using declarative, type-safe `auto_route` navigation.
///
/// `replaceInRouteName` maps `*Page` widgets to generated `*Route` classes.
@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        // Entry screen showing visits logged for the current local date.
        AutoRoute(page: TodayVisitsRoute.page, initial: true),
        AutoRoute(page: LogVisitRoute.page),
      ];
}
