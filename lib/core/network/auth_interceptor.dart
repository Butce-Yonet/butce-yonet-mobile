import 'dart:async';

import 'package:dio/dio.dart';

import '../auth/token_storage.dart';

/// Attaches the bearer token to every request and, on a 401, refreshes the
/// token once and retries in-flight requests — mirroring the web app's
/// axios interceptor (single in-flight refresh, queued retries).
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.tokenStorage,
    required this.refresh,
    required this.onSessionExpired,
  });

  final TokenStorage tokenStorage;
  final Future<String?> Function(String refreshToken) refresh;
  final void Function() onSessionExpired;

  bool _isRefreshing = false;
  Completer<String?>? _refreshCompleter;

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final tokens = await tokenStorage.read();
    if (tokens != null) {
      options.headers['Authorization'] = 'Bearer ${tokens.accessToken}';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final response = err.response;
    final requestOptions = err.requestOptions;

    if (response?.statusCode != 401 || requestOptions.extra['retried'] == true) {
      handler.next(err);
      return;
    }

    final tokens = await tokenStorage.read();
    if (tokens == null) {
      onSessionExpired();
      handler.next(err);
      return;
    }

    final newAccessToken = await _refreshOnce(tokens.refreshToken);
    if (newAccessToken == null) {
      onSessionExpired();
      handler.next(err);
      return;
    }

    try {
      requestOptions.extra['retried'] = true;
      requestOptions.headers['Authorization'] = 'Bearer $newAccessToken';
      final dio = Dio(BaseOptions(baseUrl: requestOptions.baseUrl));
      final retryResponse = await dio.fetch(requestOptions);
      handler.resolve(retryResponse);
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  Future<String?> _refreshOnce(String refreshToken) {
    if (_isRefreshing) return _refreshCompleter!.future;

    _isRefreshing = true;
    _refreshCompleter = Completer<String?>();
    refresh(refreshToken).then((token) {
      _isRefreshing = false;
      _refreshCompleter!.complete(token);
    }).catchError((Object _) {
      _isRefreshing = false;
      _refreshCompleter!.complete(null);
    });
    return _refreshCompleter!.future;
  }
}
