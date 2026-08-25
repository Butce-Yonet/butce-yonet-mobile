import '../../../core/models/currency.dart';
import '../../../core/models/recurring_interval.dart';
import '../../../core/models/subscription_status.dart';
import '../../../core/models/user_label.dart';

class Subscription {
  final int id;
  final String name;
  final double? amount;
  final Currency? currency;
  final DateTime startDate;
  final RecurringInterval frequency;
  final int? interval;
  final DateTime? nextOccurrence;
  final DateTime? lastPaidDate;
  final double? lastPaidAmount;
  final SubscriptionStatus? status;
  final List<UserLabel> labels;

  const Subscription({
    required this.id,
    required this.name,
    required this.amount,
    required this.currency,
    required this.startDate,
    required this.frequency,
    required this.interval,
    required this.nextOccurrence,
    required this.lastPaidDate,
    required this.lastPaidAmount,
    required this.status,
    required this.labels,
  });

  factory Subscription.fromJson(Map<String, dynamic> json) {
    return Subscription(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble(),
      currency: json['currency'] == null ? null : Currency.fromJson(json['currency'] as Map<String, dynamic>),
      startDate: DateTime.parse(json['startDate'] as String),
      frequency: RecurringInterval.fromJson(json['frequency'] as int),
      interval: json['interval'] as int?,
      nextOccurrence: json['nextOccurrence'] == null ? null : DateTime.parse(json['nextOccurrence'] as String),
      lastPaidDate: json['lastPaidDate'] == null ? null : DateTime.parse(json['lastPaidDate'] as String),
      lastPaidAmount: (json['lastPaidAmount'] as num?)?.toDouble(),
      status: json['status'] == null ? null : SubscriptionStatus.fromJson(json['status'] as int),
      labels: (json['labels'] as List? ?? const [])
          .map((e) => UserLabel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
