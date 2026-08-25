import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/recurring_interval.dart';
import '../../../core/models/subscription_status.dart';
import '../../../core/network/dio_providers.dart';
import '../data/subscription_model.dart';
import '../data/subscriptions_repository.dart';

final subscriptionsRepositoryProvider = Provider<SubscriptionsRepository>((ref) {
  return SubscriptionsRepository(ref.watch(apiDioProvider));
});

final subscriptionStatusFilterProvider = StateProvider<SubscriptionStatus?>((ref) => null);

class SubscriptionsController extends AsyncNotifier<List<Subscription>> {
  @override
  Future<List<Subscription>> build() {
    final status = ref.watch(subscriptionStatusFilterProvider);
    return ref.read(subscriptionsRepositoryProvider).list(status: status);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> create({
    required String name,
    double? amount,
    int? currencyId,
    required DateTime startDate,
    required RecurringInterval frequency,
    int? interval,
    List<int> labelIds = const [],
  }) async {
    await ref.read(subscriptionsRepositoryProvider).create(
        name: name, amount: amount, currencyId: currencyId, startDate: startDate, frequency: frequency, interval: interval, labelIds: labelIds);
    await refresh();
  }

  Future<void> updateSubscription({
    required int id,
    required String name,
    double? amount,
    int? currencyId,
    required DateTime startDate,
    required RecurringInterval frequency,
    int? interval,
    List<int> labelIds = const [],
  }) async {
    await ref.read(subscriptionsRepositoryProvider).update(
        id: id, name: name, amount: amount, currencyId: currencyId, startDate: startDate, frequency: frequency, interval: interval, labelIds: labelIds);
    await refresh();
  }

  Future<void> delete(int id) async {
    await ref.read(subscriptionsRepositoryProvider).delete(id);
    await refresh();
  }

  Future<void> pay({required int subscriptionId, required double amount, required int currencyId}) async {
    await ref.read(subscriptionsRepositoryProvider).pay(subscriptionId: subscriptionId, amount: amount, currencyId: currencyId);
    await refresh();
  }
}

final subscriptionsControllerProvider =
    AsyncNotifierProvider<SubscriptionsController, List<Subscription>>(SubscriptionsController.new);
