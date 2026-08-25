import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../network/api_envelope.dart';
import '../network/dio_client.dart';
import '../network/dio_providers.dart';
import 'currency.dart';

/// Currencies rarely change — fetched once and cached for the app session.
final currenciesProvider = FutureProvider<List<Currency>>((ref) async {
  final dio = ref.watch(apiDioProvider);
  return guardApiCall(() async {
    final response = await dio.get<Map<String, dynamic>>('/currencies');
    final envelope = ApiEnvelope<List<Currency>>.fromJson(
      response.data!,
      (data) => (data as List).map((e) => Currency.fromJson(e as Map<String, dynamic>)).toList(),
    );
    final currencies = List<Currency>.from(envelope.requireData());
    currencies.sort((a, b) => a.rank.compareTo(b.rank));
    return currencies;
  });
});

/// Convenience: the app's default currency (TRY) for pre-filling forms.
final defaultCurrencyProvider = Provider<Currency?>((ref) {
  final currencies = ref.watch(currenciesProvider).valueOrNull;
  if (currencies == null || currencies.isEmpty) return null;
  return currencies.firstWhere((c) => c.code == 'TRY', orElse: () => currencies.first);
});
