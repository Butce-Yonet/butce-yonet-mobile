import '../../../core/models/transaction.dart';

class CalendarDay {
  final DateTime date;
  final double totalIncome;
  final double totalExpense;
  final double netBalance;
  final int transactionCount;
  final List<Transaction> previewTransactions;

  const CalendarDay({
    required this.date,
    required this.totalIncome,
    required this.totalExpense,
    required this.netBalance,
    required this.transactionCount,
    required this.previewTransactions,
  });

  factory CalendarDay.fromJson(Map<String, dynamic> json) {
    return CalendarDay(
      date: DateTime.parse(json['date'] as String),
      totalIncome: (json['totalIncome'] as num).toDouble(),
      totalExpense: (json['totalExpense'] as num).toDouble(),
      netBalance: (json['netBalance'] as num).toDouble(),
      transactionCount: json['transactionCount'] as int? ?? 0,
      previewTransactions: (json['previewTransactions'] as List? ?? const [])
          .map((e) => Transaction.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class CalendarMonth {
  final int year;
  final int month;
  final double totalIncome;
  final double totalExpense;
  final double netBalance;
  final List<CalendarDay> days;

  const CalendarMonth({
    required this.year,
    required this.month,
    required this.totalIncome,
    required this.totalExpense,
    required this.netBalance,
    required this.days,
  });

  factory CalendarMonth.fromJson(Map<String, dynamic> json) {
    return CalendarMonth(
      year: json['year'] as int,
      month: json['month'] as int,
      totalIncome: (json['totalIncome'] as num).toDouble(),
      totalExpense: (json['totalExpense'] as num).toDouble(),
      netBalance: (json['netBalance'] as num).toDouble(),
      days: (json['days'] as List? ?? const [])
          .map((e) => CalendarDay.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  CalendarDay? dayOf(DateTime date) {
    for (final day in days) {
      if (day.date.year == date.year && day.date.month == date.month && day.date.day == date.day) {
        return day;
      }
    }
    return null;
  }
}
