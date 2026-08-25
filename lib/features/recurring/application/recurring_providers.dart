import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/recurring_interval.dart';
import '../../../core/models/transaction_type.dart';
import '../../../core/network/dio_providers.dart';
import '../data/recurring_repository.dart';
import '../data/recurring_transaction_model.dart';

final recurringRepositoryProvider = Provider<RecurringRepository>((ref) {
  return RecurringRepository(ref.watch(apiDioProvider));
});

class RecurringController extends AsyncNotifier<List<RecurringTransaction>> {
  @override
  Future<List<RecurringTransaction>> build() {
    return ref.read(recurringRepositoryProvider).list();
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> create({
    required String name,
    required String description,
    required DateTime startDate,
    DateTime? endDate,
    required RecurringInterval frequency,
    int? interval,
    required String transactionName,
    required double amount,
    required int currencyId,
    required TransactionType transactionType,
    required DateTime transactionDate,
    List<int> labelIds = const [],
  }) async {
    await ref.read(recurringRepositoryProvider).create(
          name: name,
          description: description,
          startDate: startDate,
          endDate: endDate,
          frequency: frequency,
          interval: interval,
          transactionName: transactionName,
          amount: amount,
          currencyId: currencyId,
          transactionType: transactionType,
          transactionDate: transactionDate,
          labelIds: labelIds,
        );
    await refresh();
  }

  Future<void> updateRecurring({
    required int id,
    required String name,
    required String description,
    required DateTime startDate,
    DateTime? endDate,
    required RecurringInterval frequency,
    int? interval,
  }) async {
    await ref.read(recurringRepositoryProvider).update(
        id: id, name: name, description: description, startDate: startDate, endDate: endDate, frequency: frequency, interval: interval);
    await refresh();
  }

  Future<void> delete(int id) async {
    await ref.read(recurringRepositoryProvider).delete(id);
    await refresh();
  }
}

final recurringControllerProvider = AsyncNotifierProvider<RecurringController, List<RecurringTransaction>>(RecurringController.new);
