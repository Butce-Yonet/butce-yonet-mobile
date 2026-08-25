import 'package:dio/dio.dart';

import '../../../core/models/recurring_interval.dart';
import '../../../core/models/transaction_type.dart';
import '../../../core/network/api_envelope.dart';
import '../../../core/network/dio_client.dart';
import 'recurring_transaction_model.dart';

class RecurringRepository {
  RecurringRepository(this._dio);

  final Dio _dio;

  Future<List<RecurringTransaction>> list() {
    return guardApiCall(() async {
      final response = await _dio.get<Map<String, dynamic>>('/recurringtransactions', queryParameters: {
        'PageNumber': 1,
        'PageSize': 100,
      });
      checkEnvelopeSuccess(response.data!);
      final lower = <String, dynamic>{};
      response.data!.forEach((key, value) => lower[key.toLowerCase()] = value);
      final result =
          PaginatedResult<RecurringTransaction>.fromJson(lower['data'] as Map<String, dynamic>, RecurringTransaction.fromJson);
      return result.items;
    });
  }

  Future<void> create({
    required String name,
    required String description,
    required DateTime startDate,
    DateTime? endDate,
    required RecurringInterval frequency,
    int? interval,
    required String transactionName,
    required double amount,
    required int currencyId,
    required TransactionType transactionType,
    required DateTime transactionDate,
    List<int> labelIds = const [],
  }) {
    return guardApiCall(() async {
      final response = await _dio.post<Map<String, dynamic>>('/recurringtransactions', data: {
        'Name': name,
        'Description': description,
        'StartDate': startDate.toIso8601String(),
        if (endDate != null) 'EndDate': endDate.toIso8601String(),
        'Frequency': frequency.toJson(),
        if (interval != null) 'Interval': interval,
        'Transaction': {
          'Name': transactionName,
          'Description': description,
          'Amount': amount,
          'CurrencyId': currencyId,
          'TransactionType': transactionType.toJson(),
          'TransactionDate': transactionDate.toIso8601String(),
          'Labels': labelIds,
        },
      });
      checkEnvelopeSuccess(response.data!);
    });
  }

  Future<void> update({
    required int id,
    required String name,
    required String description,
    required DateTime startDate,
    DateTime? endDate,
    required RecurringInterval frequency,
    int? interval,
  }) {
    return guardApiCall(() async {
      final response = await _dio.put<Map<String, dynamic>>('/recurringtransactions/$id', data: {
        'Name': name,
        'Description': description,
        'StartDate': startDate.toIso8601String(),
        if (endDate != null) 'EndDate': endDate.toIso8601String(),
        'Frequency': frequency.toJson(),
        if (interval != null) 'Interval': interval,
      });
      checkEnvelopeSuccess(response.data!);
    });
  }

  Future<void> delete(int id) {
    return guardApiCall(() async {
      final response = await _dio.delete<Map<String, dynamic>>('/recurringtransactions/$id');
      checkEnvelopeSuccess(response.data!);
    });
  }
}
