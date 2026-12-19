/// Formatting and validation helpers for user-entered strings.
extension NullableStringExtensions on String? {
  /// Returns `true` when the string is `null`, empty, or only whitespace.
  bool get isNullOrBlank => this == null || this!.trim().isEmpty;
}

/// Cleanup helpers for non-nullable strings.
extension StringExtensions on String {
  /// Returns the string with leading and trailing whitespace removed.
  String get normalized => trim();
}
