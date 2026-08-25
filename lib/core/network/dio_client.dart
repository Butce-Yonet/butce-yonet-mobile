import 'package:dio/dio.dart';

import '../auth/token_storage.dart';
import '../config/app_config.dart';
import 'auth_interceptor.dart';
import 'api_exception.dart';

Dio createApiDio({
  required TokenStorage tokenStorage,
  required Future<String?> Function(String refreshToken) refresh,
  required void Function() onSessionExpired,
}) {
  final dio = Dio(BaseOptions(
    baseUrl: AppConfig.apiBaseUrl,
    connectTimeout: const Duration(seconds: 20),
    receiveTimeout: const Duration(seconds: 20),
  ));
  dio.interceptors.add(AuthInterceptor(
    tokenStorage: tokenStorage,
    refresh: refresh,
    onSessionExpired: onSessionExpired,
  ));
  return dio;
}

/// Runs [request] and converts network/HTTP failures into [ApiException]
/// with a message safe to surface to the user directly. Successful envelope
/// parsing (`isSuccess`/`messages`) is still the caller's responsibility.
Future<T> guardApiCall<T>(Future<T> Function() request) async {
  try {
    return await request();
  } on DioException catch (e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.connectionError) {
      throw const ApiException('Sunucuya ulaşılamadı. İnternet bağlantınızı kontrol edin.');
    }
    final data = e.response?.data;
    if (data is Map) {
      final lower = <String, dynamic>{};
      data.forEach((key, value) => lower[key.toString().toLowerCase()] = value);
      final messages = lower['messages'];
      if (messages is List && messages.isNotEmpty) {
        throw ApiException(messages.map((m) => m.toString()).join('\n'), statusCode: e.response?.statusCode);
      }
    }
    throw ApiException('Beklenmeyen bir hata oluştu.', statusCode: e.response?.statusCode);
  }
}
