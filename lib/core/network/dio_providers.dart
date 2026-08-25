import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/auth_controller.dart';
import '../auth/auth_providers.dart';
import 'dio_client.dart';

final apiDioProvider = Provider<Dio>((ref) {
  return createApiDio(
    tokenStorage: ref.watch(tokenStorageProvider),
    refresh: (refreshToken) => ref.read(authRepositoryProvider).refresh(refreshToken),
    onSessionExpired: () => ref.read(authControllerProvider.notifier).sessionExpired(),
  );
});
