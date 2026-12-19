/// Date and time helpers used for local-day filtering and UI formatting.
extension DateTimeExtensions on DateTime {
  static const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  /// Returns `true` when this timestamp falls on the same local calendar day
  /// as [other] (ignoring hours, minutes, and seconds).
  bool isSameLocalDay(DateTime other) =>
      year == other.year && month == other.month && day == other.day;

  /// Returns `true` when this timestamp falls on today's local calendar date.
  bool get isToday => isSameLocalDay(DateTime.now());

  /// Formats the time as 24-hour `HH:mm` (e.g., `09:05` or `14:30`).
  String get formattedTime {
    final hh = hour.toString().padLeft(2, '0');
    final mm = minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  /// Formats the local calendar date as `Day, DD Mon YYYY` (e.g., `Sat, 19 Dec 2026`).
  String get formattedDate {
    final wd = _weekdays[weekday - 1];
    final mon = _months[month - 1];
    return '$wd, $day $mon $year';
  }
}
