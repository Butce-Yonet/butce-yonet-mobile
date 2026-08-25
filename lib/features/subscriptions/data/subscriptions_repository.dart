import 'package:dio/dio.dart';

import '../../../core/models/recurring_interval.dart';
import '../../../core/models/subscription_status.dart';
import '../../../core/network/api_envelope.dart';
import '../../../core/network/dio_client.dart';
import 'subscription_model.dart';

class SubscriptionsRepository {
  SubscriptionsRepository(this._dio);

  final Dio _dio;

  Future<List<Subscription>> list({SubscriptionStatus? status}) {
    return guardApiCall(() async {
      final response = await _dio.get<Map<String, dynamic>>('/subscriptions', queryParameters: {
        'PageNumber': 1,
        'PageSize': 100,
        if (status != null) 'Status': status.toJson(),
      });
      checkEnvelopeSuccess(response.data!);
      final lower = <String, dynamic>{};
      response.data!.forEach((key, value) => lower[key.toLowerCase()] = value);
      final result = PaginatedResult<Subscription>.fromJson(lower['data'] as Map<String, dynamic>, Subscription.fromJson);
      return result.items;
    });
  }

  Future<void> create({
    required String name,
    double? amount,
    int? currencyId,
    required DateTime startDate,
    required RecurringInterval frequency,
    int? interval,
    List<int> labelIds = const [],
  }) {
    return guardApiCall(() async {
      final response = await _dio.post<Map<String, dynamic>>('/subscriptions', data: {
        'Name': name,
        if (amount != null) 'Amount': amount,
        if (currencyId != null) 'CurrencyId': currencyId,
        'StartDate': startDate.toIso8601String(),
        'Frequency': frequency.toJson(),
        if (interval != null) 'Interval': interval,
        'Labels': labelIds,
      });
      checkEnvelopeSuccess(response.data!);
    });
  }

  Future<void> update({
    required int id,
    required String name,
    double? amount,
    int? currencyId,
    required DateTime startDate,
    required RecurringInterval frequency,
    int? interval,
    List<int> labelIds = const [],
  }) {
    return guardApiCall(() async {
      final response = await _dio.put<Map<String, dynamic>>('/subscriptions/$id', data: {
        'Name': name,
        if (amount != null) 'Amount': amount,
        if (currencyId != null) 'CurrencyId': currencyId,
        'StartDate': startDate.toIso8601String(),
        'Frequency': frequency.toJson(),
        if (interval != null) 'Interval': interval,
        'Labels': labelIds,
      });
      checkEnvelopeSuccess(response.data!);
    });
  }

  Future<void> delete(int id) {
    return guardApiCall(() async {
      final response = await _dio.delete<Map<String, dynamic>>('/subscriptions/$id');
      checkEnvelopeSuccess(response.data!);
    });
  }

  Future<void> pay({required int subscriptionId, required double amount, required int currencyId, DateTime? paidDate}) {
    return guardApiCall(() async {
      final response = await _dio.post<Map<String, dynamic>>('/subscriptions/$subscriptionId/pay', data: {
        'Amount': amount,
        'CurrencyId': currencyId,
        if (paidDate != null) 'PaidDate': paidDate.toIso8601String(),
      });
      checkEnvelopeSuccess(response.data!);
    });
  }
}
