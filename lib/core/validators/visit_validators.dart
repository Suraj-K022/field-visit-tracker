import 'package:reactive_forms/reactive_forms.dart';
import '../extensions/string_extensions.dart';

/// Custom `reactive_forms` validators shared across visit entry forms.
class VisitValidators {
  VisitValidators._();

  /// Validation error key emitted when text is null, empty, or whitespace only.
  static const String nonBlankKey = 'nonBlank';

  /// Rejects `null`, empty, or whitespace-only text values.
  static final Validator<dynamic> nonBlank = Validators.delegate((control) {
    final value = control.value;
    if (value is String? && value.isNullOrBlank) {
      return const {nonBlankKey: true};
    }
    return null;
  });
}
