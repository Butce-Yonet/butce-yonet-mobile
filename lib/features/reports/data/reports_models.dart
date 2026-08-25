import '../../../core/models/currency.dart';
import '../../../core/models/notebook.dart';
import '../../../core/models/transaction_type.dart';
import '../../../core/models/user_label.dart';

class PeriodSummaryReport {
  final DateTime startDate;
  final DateTime endDate;
  final double totalIncome;
  final double totalExpense;
  final double netBalance;
  final double? previousTotalIncome;
  final double? previousTotalExpense;
  final double? previousNetBalance;
  final double? incomeChangePercent;
  final double? expenseChangePercent;
  final double? netBalanceChangePercent;
  final Currency? currency;

  const PeriodSummaryReport({
    required this.startDate,
    required this.endDate,
    required this.totalIncome,
    required this.totalExpense,
    required this.netBalance,
    this.previousTotalIncome,
    this.previousTotalExpense,
    this.previousNetBalance,
    this.incomeChangePercent,
    this.expenseChangePercent,
    this.netBalanceChangePercent,
    this.currency,
  });

  factory PeriodSummaryReport.fromJson(Map<String, dynamic> json) {
    double? asDouble(dynamic v) => v == null ? null : (v as num).toDouble();
    return PeriodSummaryReport(
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      totalIncome: (json['totalIncome'] as num).toDouble(),
      totalExpense: (json['totalExpense'] as num).toDouble(),
      netBalance: (json['netBalance'] as num).toDouble(),
      previousTotalIncome: asDouble(json['previousTotalIncome']),
      previousTotalExpense: asDouble(json['previousTotalExpense']),
      previousNetBalance: asDouble(json['previousNetBalance']),
      incomeChangePercent: asDouble(json['incomeChangePercent']),
      expenseChangePercent: asDouble(json['expenseChangePercent']),
      netBalanceChangePercent: asDouble(json['netBalanceChangePercent']),
      currency: json['currency'] == null ? null : Currency.fromJson(json['currency'] as Map<String, dynamic>),
    );
  }
}

class CategorySpendingItem {
  final String categoryName;
  final double amount;
  final double percentage;
  final double previousAmount;

  const CategorySpendingItem({
    required this.categoryName,
    required this.amount,
    required this.percentage,
    required this.previousAmount,
  });

  factory CategorySpendingItem.fromJson(Map<String, dynamic> json) {
    return CategorySpendingItem(
      categoryName: json['categoryName'] as String? ?? '',
      amount: (json['amount'] as num).toDouble(),
      percentage: (json['percentage'] as num).toDouble(),
      previousAmount: (json['previousAmount'] as num).toDouble(),
    );
  }
}

class CategorySpendingReport {
  final DateTime startDate;
  final DateTime endDate;
  final double generalTotalAmount;
  final List<CategorySpendingItem> items;

  const CategorySpendingReport({
    required this.startDate,
    required this.endDate,
    required this.generalTotalAmount,
    required this.items,
  });

  factory CategorySpendingReport.fromJson(Map<String, dynamic> json) {
    return CategorySpendingReport(
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      generalTotalAmount: (json['generalTotalAmount'] as num).toDouble(),
      items: (json['items'] as List? ?? const [])
          .map((e) => CategorySpendingItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class CategorizedTransactionReportItem {
  final Notebook? notebook;
  final UserLabel? userLabel;
  final TransactionType transactionType;
  final Currency? currency;
  final double amount;
  final DateTime term;

  const CategorizedTransactionReportItem({
    required this.notebook,
    required this.userLabel,
    required this.transactionType,
    required this.currency,
    required this.amount,
    required this.term,
  });

  factory CategorizedTransactionReportItem.fromJson(Map<String, dynamic> json) {
    return CategorizedTransactionReportItem(
      notebook: json['notebook'] == null ? null : Notebook.fromJson(json['notebook'] as Map<String, dynamic>),
      userLabel: json['userLabel'] == null ? null : UserLabel.fromJson(json['userLabel'] as Map<String, dynamic>),
      transactionType: TransactionType.fromJson(json['transactionType'] as int),
      currency: json['currency'] == null ? null : Currency.fromJson(json['currency'] as Map<String, dynamic>),
      amount: (json['amount'] as num).toDouble(),
      term: DateTime.parse(json['term'] as String),
    );
  }
}

class NonCategorizedTransactionReportItem {
  final Notebook? notebook;
  final TransactionType transactionType;
  final Currency? currency;
  final double amount;
  final DateTime term;

  const NonCategorizedTransactionReportItem({
    required this.notebook,
    required this.transactionType,
    required this.currency,
    required this.amount,
    required this.term,
  });

  factory NonCategorizedTransactionReportItem.fromJson(Map<String, dynamic> json) {
    return NonCategorizedTransactionReportItem(
      notebook: json['notebookDto'] == null ? null : Notebook.fromJson(json['notebookDto'] as Map<String, dynamic>),
      transactionType: TransactionType.fromJson(json['transactionTypes'] as int),
      currency: json['currency'] == null ? null : Currency.fromJson(json['currency'] as Map<String, dynamic>),
      amount: (json['amount'] as num).toDouble(),
      term: DateTime.parse(json['term'] as String),
    );
  }
}
