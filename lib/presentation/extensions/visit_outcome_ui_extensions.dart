import 'package:material_ui/material_ui.dart';
import '../../domain/enums/visit_outcome.dart';

/// Presentation-only visual styling for [VisitOutcome].
///
/// Kept in the presentation layer so `lib/domain/` stays free of UI imports.
extension VisitOutcomeUiExtensions on VisitOutcome {
  IconData get icon => switch (this) {
        VisitOutcome.orderPlaced => Icons.shopping_bag_rounded,
        VisitOutcome.followUp => Icons.event_repeat_rounded,
        VisitOutcome.shopClosed => Icons.store_mall_directory_outlined,
        VisitOutcome.notInterested => Icons.thumb_down_off_alt_rounded,
      };

  MaterialColor get color => switch (this) {
        VisitOutcome.orderPlaced => Colors.green,
        VisitOutcome.followUp => Colors.indigo,
        VisitOutcome.shopClosed => Colors.amber,
        VisitOutcome.notInterested => Colors.blueGrey,
      };
}
