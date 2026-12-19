import 'package:material_ui/material_ui.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../domain/enums/visit_outcome.dart';
import '../extensions/visit_outcome_ui_extensions.dart';

/// Tap-friendly [VisitOutcome] chip group bound to a `reactive_forms` control.
class OutcomeChipSelector extends StatelessWidget {
  final String formControlName;

  const OutcomeChipSelector({super.key, required this.formControlName});

  @override
  Widget build(BuildContext context) {
    return ReactiveValueListenableBuilder<VisitOutcome>(
      formControlName: formControlName,
      builder: (context, control, _) {
        final selected = control.value ?? VisitOutcome.orderPlaced;

        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: VisitOutcome.values.map((outcome) {
            final isSelected = outcome == selected;
            final color = outcome.color;

            return ChoiceChip(
              selected: isSelected,
              showCheckmark: false,
              avatar: Icon(
                outcome.icon,
                size: 16,
                color: isSelected ? color.shade900 : const Color(0xFF64748B),
              ),
              label: Text(outcome.label),
              labelStyle: TextStyle(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? color.shade900 : const Color(0xFF334155),
              ),
              backgroundColor: const Color(0xFFF8FAFC),
              selectedColor: color.withValues(alpha: 0.16),
              side: BorderSide(
                color: isSelected
                    ? color.withValues(alpha: 0.55)
                    : const Color(0xFFE2E8F0),
                width: isSelected ? 1.3 : 1,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              onSelected: (_) {
                control.value = outcome;
                control.markAsDirty();
              },
            );
          }).toList(),
        );
      },
    );
  }
}
