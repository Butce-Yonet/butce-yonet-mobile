import 'package:dio/dio.dart';

import '../config/app_config.dart';
import '../network/api_exception.dart';
import 'auth_user.dart';
import 'token_storage.dart';

class AuthRepository {
  AuthRepository(this._tokenStorage)
      : _authDio = Dio(BaseOptions(
          baseUrl: AppConfig.authBaseUrl,
          // We inspect the redirect ourselves instead of following it, and
          // treat both 200 (form re-rendered with an error) and 302
          // (success) as "not an exception" so we can branch on them below.
          followRedirects: false,
          validateStatus: (status) => status != null && status < 500,
        ));

  final TokenStorage _tokenStorage;
  final Dio _authDio;

  /// The hosted login page to embed in the login [WebView]. `redirect_uri`
  /// isn't validated against a whitelist (confirmed against the live
  /// server), so we point it at a URI that only ever exists as a WebView
  /// navigation target — [completeLoginFromRedirect] intercepts it before it
  /// actually loads.
  Uri buildAuthorizeUrl() {
    return Uri.parse('${AppConfig.authBaseUrl}/connect/authorize')
        .replace(queryParameters: {'redirect_uri': AppConfig.authRedirectUri});
  }

  bool isLoginRedirect(String url) => url.startsWith(AppConfig.authRedirectUri);

  /// Extracts the tokens the auth server appended as query params once the
  /// WebView navigates to our redirect URI, and persists them.
  Future<AuthUser> completeLoginFromRedirect(Uri redirectUri) async {
    final query = redirectUri.queryParameters;
    final accessToken = query['access_token'];
    final refreshToken = query['refresh_token'];
    if (accessToken == null || refreshToken == null) {
      throw const ApiException('Giriş sırasında beklenmeyen bir hata oluştu.');
    }

    await _tokenStorage.save(AuthTokens(accessToken: accessToken, refreshToken: refreshToken));
    return AuthUser.fromAccessToken(accessToken);
  }

  /// Returns the new access token, or null if the refresh token is no longer
  /// valid (caller should treat this as "logged out").
  Future<String?> refresh(String refreshToken) async {
    try {
      final response = await _authDio.post<Map<String, dynamic>>(
        '/connect/refresh_token',
        queryParameters: {'refreshToken': refreshToken},
        options: Options(validateStatus: (status) => status != null && status < 500),
      );
      if (response.statusCode != 200 || response.data == null) return null;

      final map = <String, dynamic>{};
      response.data!.forEach((key, value) => map[key.toLowerCase()] = value);
      final newAccessToken = map['accesstoken'] as String?;
      if (newAccessToken == null) return null;

      await _tokenStorage.saveAccessToken(newAccessToken);
      return newAccessToken;
    } on DioException {
      return null;
    }
  }

  Future<AuthUser?> currentUserFromStorage() async {
    final tokens = await _tokenStorage.read();
    if (tokens == null) return null;
    return AuthUser.fromAccessToken(tokens.accessToken);
  }

  Future<void> logout() => _tokenStorage.clear();
}
