// Date and time formatting with Macedonian month and weekday names.

const List<String> _months = [
  'јануари',
  'февруари',
  'март',
  'април',
  'мај',
  'јуни',
  'јули',
  'август',
  'септември',
  'октомври',
  'ноември',
  'декември',
];

const List<String> _shortMonths = [
  'јан',
  'фев',
  'мар',
  'апр',
  'мај',
  'јун',
  'јул',
  'авг',
  'сеп',
  'окт',
  'ное',
  'дек',
];

const List<String> _weekdays = [
  'понеделник',
  'вторник',
  'среда',
  'четврток',
  'петок',
  'сабота',
  'недела',
];

String _twoDigits(int value) => value.toString().padLeft(2, '0');

/// Short date, e.g. `20.01.2027`.
String formatDate(DateTime date) =>
    '${_twoDigits(date.day)}.${_twoDigits(date.month)}.${date.year}';

/// Time of day, e.g. `09:00`.
String formatTime(DateTime date) =>
    '${_twoDigits(date.hour)}:${_twoDigits(date.minute)}';

/// Long date with the weekday, e.g. `среда, 20 јануари 2027`.
String formatLongDate(DateTime date) =>
    '${_weekdays[date.weekday - 1]}, '
    '${date.day} ${_months[date.month - 1]} ${date.year}';

/// Short month name, e.g. `јан`.
String formatShortMonth(DateTime date) => _shortMonths[date.month - 1];

/// Formats a non-negative [duration] as `X дена, Y часа`,
/// e.g. `3 дена, 5 часа`.
///
/// Counts that end in 1 (but not 11) take the singular form, as Macedonian
/// grammar requires: `1 ден, 21 час`.
String formatDaysHours(Duration duration) {
  assert(!duration.isNegative, 'Pass duration.abs() for past dates.');
  final days = duration.inDays;
  final hours = duration.inHours.remainder(24);
  return '$days ${_noun(days, 'ден', 'дена')}, '
      '$hours ${_noun(hours, 'час', 'часа')}';
}

String _noun(int count, String singular, String plural) =>
    count % 10 == 1 && count % 100 != 11 ? singular : plural;
