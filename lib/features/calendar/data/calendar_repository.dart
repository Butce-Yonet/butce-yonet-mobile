import 'package:dio/dio.dart';

import '../../../core/network/api_envelope.dart';
import '../../../core/network/dio_client.dart';
import 'calendar_models.dart';

class CalendarRepository {
  CalendarRepository(this._dio);

  final Dio _dio;

  Future<CalendarMonth> getMonth({required int year, required int month}) {
    return guardApiCall(() async {
      final response = await _dio.get<Map<String, dynamic>>('/transactions/calendar', queryParameters: {
        'Year': year,
        'Month': month,
        'PreviewCount': 5,
      });
      final envelope = ApiEnvelope<CalendarMonth>.fromJson(
        response.data!,
        (data) => CalendarMonth.fromJson(data as Map<String, dynamic>),
      );
      return envelope.requireData();
    });
  }
}
