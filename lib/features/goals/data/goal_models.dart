import '../../../core/models/currency.dart';
import '../../../core/models/user_label.dart';

class Goal {
  final int id;
  final String name;
  final double targetAmount;
  final double currentAmount;
  final double remainingAmount;
  final double progressPercent;
  final bool isCompleted;
  final Currency? currency;
  final DateTime? deadline;
  final List<UserLabel> labels;

  const Goal({
    required this.id,
    required this.name,
    required this.targetAmount,
    required this.currentAmount,
    required this.remainingAmount,
    required this.progressPercent,
    required this.isCompleted,
    required this.currency,
    required this.deadline,
    required this.labels,
  });

  factory Goal.fromJson(Map<String, dynamic> json) {
    return Goal(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      targetAmount: (json['targetAmount'] as num).toDouble(),
      currentAmount: (json['currentAmount'] as num).toDouble(),
      remainingAmount: (json['remainingAmount'] as num).toDouble(),
      progressPercent: (json['progressPercent'] as num).toDouble(),
      isCompleted: json['isCompleted'] as bool? ?? false,
      currency: json['currency'] == null ? null : Currency.fromJson(json['currency'] as Map<String, dynamic>),
      deadline: json['deadline'] == null ? null : DateTime.parse(json['deadline'] as String),
      labels: (json['labels'] as List? ?? const [])
          .map((e) => UserLabel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class GoalMetrics {
  final int activeGoalCount;
  final int completedGoalCount;
  final double totalTargetAmount;
  final double totalSavedAmount;
  final Currency? currency;

  const GoalMetrics({
    required this.activeGoalCount,
    required this.completedGoalCount,
    required this.totalTargetAmount,
    required this.totalSavedAmount,
    required this.currency,
  });

  factory GoalMetrics.fromJson(Map<String, dynamic> json) {
    return GoalMetrics(
      activeGoalCount: json['activeGoalCount'] as int? ?? 0,
      completedGoalCount: json['completedGoalCount'] as int? ?? 0,
      totalTargetAmount: (json['totalTargetAmount'] as num?)?.toDouble() ?? 0,
      totalSavedAmount: (json['totalSavedAmount'] as num?)?.toDouble() ?? 0,
      currency: json['currency'] == null ? null : Currency.fromJson(json['currency'] as Map<String, dynamic>),
    );
  }
}
