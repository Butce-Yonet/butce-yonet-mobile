import 'package:dio/dio.dart';

import '../../../core/models/user_label.dart';
import '../../../core/network/api_envelope.dart';
import '../../../core/network/dio_client.dart';

class LabelsRepository {
  LabelsRepository(this._dio);

  final Dio _dio;

  Future<List<UserLabel>> getAll() {
    return guardApiCall(() async {
      final response = await _dio.get<Map<String, dynamic>>('/UserLabels');
      final envelope = ApiEnvelope<List<UserLabel>>.fromJson(
        response.data!,
        (data) => (data as List).map((e) => UserLabel.fromJson(e as Map<String, dynamic>)).toList(),
      );
      return envelope.requireData();
    });
  }

  Future<void> create({required String name, required String colorCode}) {
    return guardApiCall(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '/UserLabels',
        data: {'Name': name, 'ColorCode': colorCode},
      );
      checkEnvelopeSuccess(response.data!);
    });
  }

  Future<void> update({required int id, required String name, required String colorCode}) {
    return guardApiCall(() async {
      final response = await _dio.put<Map<String, dynamic>>(
        '/UserLabels',
        data: {'Id': id, 'Name': name, 'ColorCode': colorCode},
      );
      checkEnvelopeSuccess(response.data!);
    });
  }

  Future<void> delete(int id) {
    return guardApiCall(() async {
      final response = await _dio.delete<Map<String, dynamic>>('/UserLabels/$id');
      checkEnvelopeSuccess(response.data!);
    });
  }
}
