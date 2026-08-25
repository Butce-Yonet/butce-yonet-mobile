/// Mirrors `RecurringTransactionIntervals` on the API — serialized as an
/// integer ordinal, same as [TransactionType].
enum RecurringInterval {
  daily,
  weekly,
  monthly,
  yearly,
  lastDayOfTheMonth,
  firstBusinessDayOfTheMonth,
  lastBusinessDayOfTheMonth,
  xThOfTheMonth;

  factory RecurringInterval.fromJson(int value) => RecurringInterval.values[value];

  int toJson() => index;

  /// Whether this interval takes a numeric `Interval` value — every other
  /// frequency is self-describing (e.g. "ayın son günü") and needs none.
  bool get needsIntervalNumber => this != RecurringInterval.lastDayOfTheMonth &&
      this != RecurringInterval.firstBusinessDayOfTheMonth &&
      this != RecurringInterval.lastBusinessDayOfTheMonth;
}
