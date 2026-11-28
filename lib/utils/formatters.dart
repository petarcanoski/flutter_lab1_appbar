String _twoDigits(int n) => n.toString().padLeft(2, '0');

const List<String> _weekdays = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

/// e.g. 20.01.2027
String formatDate(DateTime date) =>
    '${_twoDigits(date.day)}.${_twoDigits(date.month)}.${date.year}';

/// e.g. 09:00
String formatTime(DateTime date) =>
    '${_twoDigits(date.hour)}:${_twoDigits(date.minute)}';

/// e.g. Wednesday
String formatWeekday(DateTime date) => _weekdays[date.weekday - 1];

/// Formats a duration as "X days, Y hours". Negative durations are shown
/// by their absolute value (the caller decides how to label past exams).
String formatTimeRemaining(Duration duration) {
  final d = duration.abs();
  final days = d.inDays;
  final hours = d.inHours % 24;
  return '$days ${days == 1 ? 'day' : 'days'}, '
      '$hours ${hours == 1 ? 'hour' : 'hours'}';
}
