import 'package:dio/dio.dart';

import '../../../core/models/transaction_type.dart';
import '../../../core/network/api_envelope.dart';
import '../../../core/network/dio_client.dart';
import 'reports_models.dart';

class ReportsRepository {
  ReportsRepository(this._dio);

  final Dio _dio;

  Future<PeriodSummaryReport> periodSummary({required DateTime start, required DateTime end, int? currencyId}) {
    return guardApiCall(() async {
      final response = await _dio.get<Map<String, dynamic>>('/Reports/period-summary', queryParameters: {
        'StartDate': start.toIso8601String(),
        'EndDate': end.toIso8601String(),
        if (currencyId != null) 'CurrencyId': currencyId,
      });
      final envelope = ApiEnvelope<PeriodSummaryReport>.fromJson(
        response.data!,
        (data) => PeriodSummaryReport.fromJson(data as Map<String, dynamic>),
      );
      return envelope.requireData();
    });
  }

  Future<CategorySpendingReport> categorySpending({required DateTime start, required DateTime end, int? currencyId}) {
    return guardApiCall(() async {
      final response = await _dio.get<Map<String, dynamic>>('/Reports/category-spending', queryParameters: {
        'StartDate': start.toIso8601String(),
        'EndDate': end.toIso8601String(),
        if (currencyId != null) 'CurrencyId': currencyId,
      });
      final envelope = ApiEnvelope<CategorySpendingReport>.fromJson(
        response.data!,
        (data) => CategorySpendingReport.fromJson(data as Map<String, dynamic>),
      );
      return envelope.requireData();
    });
  }

  Future<List<CategorizedTransactionReportItem>> categorizedTransactions({
    required TransactionType transactionType,
    DateTime? start,
    DateTime? end,
    int? notebookLabelId,
    int? currencyId,
  }) {
    return guardApiCall(() async {
      final response = await _dio.get<Map<String, dynamic>>('/Reports/transactions/categorized', queryParameters: {
        'TransactionTypes': transactionType.toJson(),
        if (start != null) 'StartDate': start.toIso8601String(),
        if (end != null) 'EndDate': end.toIso8601String(),
        if (notebookLabelId != null) 'NotebookLabelId': notebookLabelId,
        if (currencyId != null) 'CurrencyId': currencyId,
      });
      final envelope = ApiEnvelope<List<CategorizedTransactionReportItem>>.fromJson(
        response.data!,
        (data) => (data as List)
            .map((e) => CategorizedTransactionReportItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
      return envelope.requireData();
    });
  }

  Future<List<NonCategorizedTransactionReportItem>> nonCategorizedTransactions({
    required TransactionType transactionType,
    DateTime? start,
    DateTime? end,
    int? currencyId,
  }) {
    return guardApiCall(() async {
      final response = await _dio.get<Map<String, dynamic>>('/Reports/transactions/noncategorized', queryParameters: {
        'TransactionTypes': transactionType.toJson(),
        if (start != null) 'StartDate': start.toIso8601String(),
        if (end != null) 'EndDate': end.toIso8601String(),
        if (currencyId != null) 'CurrencyId': currencyId,
      });
      final envelope = ApiEnvelope<List<NonCategorizedTransactionReportItem>>.fromJson(
        response.data!,
        (data) => (data as List)
            .map((e) => NonCategorizedTransactionReportItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
      return envelope.requireData();
    });
  }
}
