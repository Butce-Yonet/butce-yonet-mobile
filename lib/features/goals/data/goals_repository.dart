import 'package:dio/dio.dart';

import '../../../core/network/api_envelope.dart';
import '../../../core/network/dio_client.dart';
import 'goal_models.dart';

class GoalsRepository {
  GoalsRepository(this._dio);

  final Dio _dio;

  Future<List<Goal>> list({bool? isCompleted}) {
    return guardApiCall(() async {
      final response = await _dio.get<Map<String, dynamic>>('/goals', queryParameters: {
        'PageNumber': 1,
        'PageSize': 100,
        if (isCompleted != null) 'IsCompleted': isCompleted,
      });
      checkEnvelopeSuccess(response.data!);
      final lower = <String, dynamic>{};
      response.data!.forEach((key, value) => lower[key.toLowerCase()] = value);
      final result = PaginatedResult<Goal>.fromJson(lower['data'] as Map<String, dynamic>, Goal.fromJson);
      return result.items;
    });
  }

  Future<GoalMetrics> metrics() {
    return guardApiCall(() async {
      final response = await _dio.get<Map<String, dynamic>>('/goals/metrics');
      final envelope = ApiEnvelope<GoalMetrics>.fromJson(
        response.data!,
        (data) => GoalMetrics.fromJson(data as Map<String, dynamic>),
      );
      return envelope.requireData();
    });
  }

  Future<void> create({
    required String name,
    required double targetAmount,
    required int currencyId,
    DateTime? deadline,
    List<int> labelIds = const [],
  }) {
    return guardApiCall(() async {
      final response = await _dio.post<Map<String, dynamic>>('/goals', data: {
        'Name': name,
        'TargetAmount': targetAmount,
        'CurrencyId': currencyId,
        if (deadline != null) 'Deadline': deadline.toIso8601String(),
        'Labels': labelIds,
      });
      checkEnvelopeSuccess(response.data!);
    });
  }

  Future<void> update({
    required int id,
    required String name,
    required double targetAmount,
    required int currencyId,
    DateTime? deadline,
    List<int> labelIds = const [],
  }) {
    return guardApiCall(() async {
      final response = await _dio.put<Map<String, dynamic>>('/goals/$id', data: {
        'Name': name,
        'TargetAmount': targetAmount,
        'CurrencyId': currencyId,
        if (deadline != null) 'Deadline': deadline.toIso8601String(),
        'Labels': labelIds,
      });
      checkEnvelopeSuccess(response.data!);
    });
  }

  Future<void> delete(int id) {
    return guardApiCall(() async {
      final response = await _dio.delete<Map<String, dynamic>>('/goals/$id');
      checkEnvelopeSuccess(response.data!);
    });
  }

  Future<void> contribute({required int goalId, required double amount, DateTime? contributionDate}) {
    return guardApiCall(() async {
      final response = await _dio.post<Map<String, dynamic>>('/goals/$goalId/contribute', data: {
        'Amount': amount,
        if (contributionDate != null) 'ContributionDate': contributionDate.toIso8601String(),
      });
      checkEnvelopeSuccess(response.data!);
    });
  }
}
