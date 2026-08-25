import 'jwt.dart';

/// Derived from the access token JWT payload (sub/email/name/family_name),
/// which is simpler and more reliable than the auth server's `/app/userinfo`
/// endpoint, whose claims come back keyed by long XML claim-type URIs.
class AuthUser {
  final String id;
  final String email;
  final String firstName;
  final String lastName;

  const AuthUser({required this.id, required this.email, required this.firstName, required this.lastName});

  String get fullName => [firstName, lastName].where((s) => s.isNotEmpty).join(' ');

  factory AuthUser.fromAccessToken(String accessToken) {
    final claims = decodeJwtPayload(accessToken);
    return AuthUser(
      id: claims['sub']?.toString() ?? '',
      email: claims['email']?.toString() ?? claims['preferred_username']?.toString() ?? '',
      firstName: claims['name']?.toString() ?? '',
      lastName: claims['family_name']?.toString() ?? '',
    );
  }
}
