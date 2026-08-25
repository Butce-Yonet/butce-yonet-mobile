import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/transaction_type.dart';
import '../../../core/network/dio_providers.dart';
import '../../../core/utils/date_ranges.dart';
import '../data/reports_models.dart';
import '../data/reports_repository.dart';

final reportsRepositoryProvider = Provider<ReportsRepository>((ref) {
  return ReportsRepository(ref.watch(apiDioProvider));
});

enum ReportRangePreset { thisMonth, lastMonth, last30Days }

final reportRangePresetProvider = StateProvider<ReportRangePreset>((ref) => ReportRangePreset.thisMonth);

final reportRangeProvider = Provider<DateRange>((ref) {
  switch (ref.watch(reportRangePresetProvider)) {
    case ReportRangePreset.thisMonth:
      return currentMonthRange();
    case ReportRangePreset.lastMonth:
      return previousMonthRange();
    case ReportRangePreset.last30Days:
      return lastNDaysRange(30);
  }
});

final periodSummaryProvider = FutureProvider.autoDispose<PeriodSummaryReport>((ref) {
  final range = ref.watch(reportRangeProvider);
  return ref.watch(reportsRepositoryProvider).periodSummary(start: range.start, end: range.end);
});

final categorySpendingProvider = FutureProvider.autoDispose<CategorySpendingReport>((ref) {
  final range = ref.watch(reportRangeProvider);
  return ref.watch(reportsRepositoryProvider).categorySpending(start: range.start, end: range.end);
});

/// Dashboard always shows the current month regardless of the Reports tab's
/// selected range.
final dashboardPeriodSummaryProvider = FutureProvider.autoDispose<PeriodSummaryReport>((ref) {
  final range = currentMonthRange();
  return ref.watch(reportsRepositoryProvider).periodSummary(start: range.start, end: range.end);
});

final dashboardCategorySpendingProvider = FutureProvider.autoDispose<CategorySpendingReport>((ref) {
  final range = currentMonthRange();
  return ref.watch(reportsRepositoryProvider).categorySpending(start: range.start, end: range.end);
});

/// Detailed report tab (mirrors the web "Detaylı Rapor" categorized /
/// non-categorized toggle).
enum DetailedReportTab { categorized, nonCategorized }

final detailedReportTabProvider = StateProvider<DetailedReportTab>((ref) => DetailedReportTab.categorized);

/// Defaults to Expense, matching the web component's default filter (most
/// people opening a detailed report want "where did my money go").
final detailedReportTypeProvider = StateProvider<TransactionType>((ref) => TransactionType.expense);

final detailedReportLabelIdProvider = StateProvider<int?>((ref) => null);

final categorizedReportProvider = FutureProvider.autoDispose<List<CategorizedTransactionReportItem>>((ref) {
  final range = ref.watch(reportRangeProvider);
  final type = ref.watch(detailedReportTypeProvider);
  final labelId = ref.watch(detailedReportLabelIdProvider);
  return ref.watch(reportsRepositoryProvider).categorizedTransactions(
        transactionType: type,
        start: range.start,
        end: range.end,
        notebookLabelId: labelId,
      );
});

final nonCategorizedReportProvider = FutureProvider.autoDispose<List<NonCategorizedTransactionReportItem>>((ref) {
  final range = ref.watch(reportRangeProvider);
  final type = ref.watch(detailedReportTypeProvider);
  return ref.watch(reportsRepositoryProvider).nonCategorizedTransactions(
        transactionType: type,
        start: range.start,
        end: range.end,
      );
});
