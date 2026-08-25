/// Central place for backend endpoints. Defaults to production; override for
/// local development with e.g.
/// `flutter run --dart-define=API_BASE_URL=http://10.0.2.2:5088/api --dart-define=AUTH_BASE_URL=http://10.0.2.2:5292`
class AppConfig {
  AppConfig._();

  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.butceyonet.com/api',
  );

  static const String authBaseUrl = String.fromEnvironment(
    'AUTH_BASE_URL',
    defaultValue: 'https://auth.butceyonet.com',
  );

  /// Any non-empty URI works as the auth redirect target since the auth
  /// server does not whitelist redirect_uri — this is never actually
  /// navigated to, only used to build the login POST and parse tokens back
  /// out of the Location header.
  static const String authRedirectUri = 'app.butceyonet.mobile://auth/callback';
}
