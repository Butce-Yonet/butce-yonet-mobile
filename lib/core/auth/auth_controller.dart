import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'auth_providers.dart';
import 'auth_user.dart';

/// Holds the current signed-in user (or null). Drives the router's
/// auth guard and is the single source of truth other features read to
/// know whether a session is active.
class AuthController extends AsyncNotifier<AuthUser?> {
  @override
  Future<AuthUser?> build() {
    return ref.read(authRepositoryProvider).currentUserFromStorage();
  }

  /// Completes login using the tokens the auth WebView captured off its
  /// redirect URI.
  Future<bool> completeLoginFromRedirect(Uri redirectUri) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() {
      return ref.read(authRepositoryProvider).completeLoginFromRedirect(redirectUri);
    });
    return !state.hasError;
  }

  Future<void> logout() async {
    await ref.read(authRepositoryProvider).logout();
    state = const AsyncData(null);
  }

  /// Called by the API Dio client's interceptor when a refresh attempt
  /// fails — clears the session without another network round trip.
  Future<void> sessionExpired() async {
    await ref.read(authRepositoryProvider).logout();
    state = const AsyncData(null);
  }
}

final authControllerProvider = AsyncNotifierProvider<AuthController, AuthUser?>(AuthController.new);
