import 'dart:convert';

/// Minimal JWT payload decoder — no signature verification is performed
/// (the token is only ever received directly from our own trusted auth
/// server over HTTPS), just base64url-decodes the claims for display data.
Map<String, dynamic> decodeJwtPayload(String token) {
  final parts = token.split('.');
  if (parts.length != 3) return const {};
  var payload = parts[1];
  payload = payload.replaceAll('-', '+').replaceAll('_', '/');
  switch (payload.length % 4) {
    case 2:
      payload += '==';
    case 3:
      payload += '=';
  }
  final decoded = utf8.decode(base64.decode(payload));
  final json = jsonDecode(decoded);
  return json is Map<String, dynamic> ? json : const {};
}
