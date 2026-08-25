import '../../../core/models/recurring_interval.dart';
import '../../../core/models/transaction.dart';

class RecurringTransaction {
  final int id;
  final String name;
  final String description;
  final DateTime startDate;
  final DateTime? endDate;
  final RecurringInterval frequency;
  final int? interval;
  final DateTime? nextOccurrence;
  final Transaction? transaction;

  const RecurringTransaction({
    required this.id,
    required this.name,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.frequency,
    required this.interval,
    required this.nextOccurrence,
    required this.transaction,
  });

  factory RecurringTransaction.fromJson(Map<String, dynamic> json) {
    return RecurringTransaction(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] == null ? null : DateTime.parse(json['endDate'] as String),
      frequency: RecurringInterval.fromJson(json['frequency'] as int),
      interval: json['interval'] as int?,
      nextOccurrence: json['nextOccurrence'] == null ? null : DateTime.parse(json['nextOccurrence'] as String),
      transaction: json['transaction'] == null ? null : Transaction.fromJson(json['transaction'] as Map<String, dynamic>),
    );
  }
}
