import 'package:dio/dio.dart';

import '../../../core/models/transaction.dart';
import '../../../core/models/transaction_type.dart';
import '../../../core/network/api_envelope.dart';
import '../../../core/network/dio_client.dart';

class TransactionsFilter {
  final int? notebookId;
  final DateTime? startTime;
  final DateTime? endTime;
  final String? name;
  final TransactionType? transactionType;
  final List<int> labelIds;

  const TransactionsFilter({
    this.notebookId,
    this.startTime,
    this.endTime,
    this.name,
    this.transactionType,
    this.labelIds = const [],
  });

  bool get isEmpty =>
      notebookId == null && startTime == null && endTime == null && (name == null || name!.isEmpty) &&
      transactionType == null && labelIds.isEmpty;

  Map<String, dynamic> toQuery() {
    return {
      if (notebookId != null) 'NotebookId': notebookId,
      if (startTime != null) 'StartTime': startTime!.toIso8601String(),
      if (endTime != null) 'EndTime': endTime!.toIso8601String(),
      if (name != null && name!.isNotEmpty) 'Name': name,
      if (transactionType != null) 'TransactionType': transactionType!.toJson(),
      if (labelIds.isNotEmpty) 'LabelIds': labelIds,
    };
  }
}

class TransactionsRepository {
  TransactionsRepository(this._dio);

  final Dio _dio;

  Future<PaginatedResult<Transaction>> list({
    required int pageNumber,
    int pageSize = 20,
    TransactionsFilter filter = const TransactionsFilter(),
  }) {
    return guardApiCall(() async {
      final response = await _dio.get<Map<String, dynamic>>('/transactions', queryParameters: {
        'PageNumber': pageNumber,
        'PageSize': pageSize,
        ...filter.toQuery(),
      });
      checkEnvelopeSuccess(response.data!);
      final lower = <String, dynamic>{};
      response.data!.forEach((key, value) => lower[key.toLowerCase()] = value);
      return PaginatedResult<Transaction>.fromJson(lower['data'] as Map<String, dynamic>, Transaction.fromJson);
    });
  }

  Future<Transaction> getById(int id) {
    return guardApiCall(() async {
      final response = await _dio.get<Map<String, dynamic>>('/transactions/$id');
      final envelope = ApiEnvelope<Transaction>.fromJson(
        response.data!,
        (data) => Transaction.fromJson(data as Map<String, dynamic>),
      );
      return envelope.requireData();
    });
  }

  Future<void> create({
    required String name,
    required String description,
    required double amount,
    required int currencyId,
    required TransactionType transactionType,
    required DateTime transactionDate,
    required List<int> labelIds,
  }) {
    return guardApiCall(() async {
      final response = await _dio.post<Map<String, dynamic>>('/transactions', data: {
        'Transactions': [
          {
            'Name': name,
            'Description': description,
            'Amount': amount,
            'CurrencyId': currencyId,
            'TransactionType': transactionType.toJson(),
            'TransactionDate': transactionDate.toIso8601String(),
            'Labels': labelIds,
          }
        ],
      });
      checkEnvelopeSuccess(response.data!);
    });
  }

  Future<void> update({
    required int transactionId,
    required String name,
    required String description,
    required double amount,
    required int currencyId,
    required TransactionType transactionType,
    required DateTime transactionDate,
    required List<int> labelIds,
  }) {
    return guardApiCall(() async {
      final response = await _dio.put<Map<String, dynamic>>('/transactions', data: {
        'TransactionId': transactionId,
        'Name': name,
        'Description': description,
        'Amount': amount,
        'CurrencyId': currencyId,
        'TransactionType': transactionType.toJson(),
        'TransactionDate': transactionDate.toIso8601String(),
        'Labels': labelIds,
      });
      checkEnvelopeSuccess(response.data!);
    });
  }

  Future<void> delete(int id) {
    return guardApiCall(() async {
      final response = await _dio.delete<Map<String, dynamic>>('/transactions/$id');
      checkEnvelopeSuccess(response.data!);
    });
  }
}
