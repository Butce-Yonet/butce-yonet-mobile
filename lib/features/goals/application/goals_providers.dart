import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_providers.dart';
import '../data/goal_models.dart';
import '../data/goals_repository.dart';

final goalsRepositoryProvider = Provider<GoalsRepository>((ref) {
  return GoalsRepository(ref.watch(apiDioProvider));
});

final goalMetricsProvider = FutureProvider.autoDispose<GoalMetrics>((ref) {
  return ref.watch(goalsRepositoryProvider).metrics();
});

enum GoalsTab { active, completed }

final goalsTabProvider = StateProvider<GoalsTab>((ref) => GoalsTab.active);

class GoalsController extends AsyncNotifier<List<Goal>> {
  @override
  Future<List<Goal>> build() {
    final tab = ref.watch(goalsTabProvider);
    return ref.read(goalsRepositoryProvider).list(isCompleted: tab == GoalsTab.completed);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> create({
    required String name,
    required double targetAmount,
    required int currencyId,
    DateTime? deadline,
    List<int> labelIds = const [],
  }) async {
    await ref
        .read(goalsRepositoryProvider)
        .create(name: name, targetAmount: targetAmount, currencyId: currencyId, deadline: deadline, labelIds: labelIds);
    ref.invalidate(goalMetricsProvider);
    await refresh();
  }

  Future<void> updateGoal({
    required int id,
    required String name,
    required double targetAmount,
    required int currencyId,
    DateTime? deadline,
    List<int> labelIds = const [],
  }) async {
    await ref.read(goalsRepositoryProvider).update(
        id: id, name: name, targetAmount: targetAmount, currencyId: currencyId, deadline: deadline, labelIds: labelIds);
    ref.invalidate(goalMetricsProvider);
    await refresh();
  }

  Future<void> delete(int id) async {
    await ref.read(goalsRepositoryProvider).delete(id);
    ref.invalidate(goalMetricsProvider);
    await refresh();
  }

  Future<void> contribute({required int goalId, required double amount}) async {
    await ref.read(goalsRepositoryProvider).contribute(goalId: goalId, amount: amount);
    ref.invalidate(goalMetricsProvider);
    await refresh();
  }
}

final goalsControllerProvider = AsyncNotifierProvider<GoalsController, List<Goal>>(GoalsController.new);
