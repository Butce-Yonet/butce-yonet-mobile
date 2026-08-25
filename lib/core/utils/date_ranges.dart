/// Simple [start, end] pair (inclusive) — used wherever the app needs a
/// reporting period without pulling in Flutter's Material-only DateTimeRange.
class DateRange {
  final DateTime start;
  final DateTime end;
  const DateRange(this.start, this.end);
}

DateRange currentMonthRange([DateTime? now]) {
  final today = now ?? DateTime.now();
  final start = DateTime(today.year, today.month, 1);
  final end = DateTime(today.year, today.month + 1, 1).subtract(const Duration(seconds: 1));
  return DateRange(start, end);
}

DateRange previousMonthRange([DateTime? now]) {
  final today = now ?? DateTime.now();
  final firstOfThisMonth = DateTime(today.year, today.month, 1);
  final start = DateTime(today.year, today.month - 1, 1);
  final end = firstOfThisMonth.subtract(const Duration(seconds: 1));
  return DateRange(start, end);
}

DateRange lastNDaysRange(int days, [DateTime? now]) {
  final today = now ?? DateTime.now();
  final end = DateTime(today.year, today.month, today.day, 23, 59, 59);
  final start = end.subtract(Duration(days: days - 1));
  return DateRange(DateTime(start.year, start.month, start.day), end);
}
