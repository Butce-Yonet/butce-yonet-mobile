import 'currency.dart';
import 'notebook.dart';
import 'transaction_type.dart';
import 'user_label.dart';

class Transaction {
  final int id;
  final int notebookId;
  final int? goalId;
  final String name;
  final String description;
  final double amount;
  final TransactionType transactionType;
  final bool isMatched;
  final DateTime transactionDate;
  final Notebook? notebook;
  final Currency? currency;
  final List<UserLabel> labels;

  const Transaction({
    required this.id,
    required this.notebookId,
    required this.goalId,
    required this.name,
    required this.description,
    required this.amount,
    required this.transactionType,
    required this.isMatched,
    required this.transactionDate,
    required this.notebook,
    required this.currency,
    required this.labels,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] as int,
      notebookId: json['notebookId'] as int,
      goalId: json['goalId'] as int?,
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      amount: (json['amount'] as num).toDouble(),
      transactionType: TransactionType.fromJson(json['transactionType'] as int),
      isMatched: json['isMatched'] as bool? ?? false,
      transactionDate: DateTime.parse(json['transactionDate'] as String),
      notebook: json['notebook'] == null ? null : Notebook.fromJson(json['notebook'] as Map<String, dynamic>),
      currency: json['currency'] == null ? null : Currency.fromJson(json['currency'] as Map<String, dynamic>),
      labels: (json['labels'] as List? ?? const [])
          .map((e) => UserLabel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
