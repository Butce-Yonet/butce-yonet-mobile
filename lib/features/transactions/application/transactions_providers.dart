import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/transaction.dart';
import '../../../core/network/dio_providers.dart';
import '../data/transactions_repository.dart';

final transactionsRepositoryProvider = Provider<TransactionsRepository>((ref) {
  return TransactionsRepository(ref.watch(apiDioProvider));
});

class TransactionsListState {
  final List<Transaction> items;
  final int page;
  final bool hasMore;
  final bool loadingMore;
  final TransactionsFilter filter;

  const TransactionsListState({
    this.items = const [],
    this.page = 0,
    this.hasMore = true,
    this.loadingMore = false,
    this.filter = const TransactionsFilter(),
  });

  TransactionsListState copyWith({
    List<Transaction>? items,
    int? page,
    bool? hasMore,
    bool? loadingMore,
    TransactionsFilter? filter,
  }) {
    return TransactionsListState(
      items: items ?? this.items,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      loadingMore: loadingMore ?? this.loadingMore,
      filter: filter ?? this.filter,
    );
  }
}

/// Backs the Transactions tab: a filterable, paginated feed with
/// infinite-scroll loading. [refresh]/[applyFilter] reset to page 1;
/// [loadMore] appends the next page.
class TransactionsListController extends AsyncNotifier<TransactionsListState> {
  @override
  Future<TransactionsListState> build() => _loadFirstPage(const TransactionsFilter());

  Future<TransactionsListState> _loadFirstPage(TransactionsFilter filter) async {
    final result = await ref.read(transactionsRepositoryProvider).list(pageNumber: 1, filter: filter);
    return TransactionsListState(
      items: result.items,
      page: 1,
      hasMore: result.pageNumber < result.totalPages,
      filter: filter,
    );
  }

  Future<void> applyFilter(TransactionsFilter filter) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _loadFirstPage(filter));
  }

  Future<void> refresh() async {
    final filter = state.valueOrNull?.filter ?? const TransactionsFilter();
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _loadFirstPage(filter));
  }

  Future<void> loadMore() async {
    final current = state.valueOrNull;
    if (current == null || !current.hasMore || current.loadingMore) return;
    state = AsyncData(current.copyWith(loadingMore: true));
    final nextPage = current.page + 1;
    try {
      final result = await ref.read(transactionsRepositoryProvider).list(pageNumber: nextPage, filter: current.filter);
      state = AsyncData(current.copyWith(
        items: [...current.items, ...result.items],
        page: nextPage,
        hasMore: nextPage < result.totalPages,
        loadingMore: false,
      ));
    } catch (_) {
      state = AsyncData(current.copyWith(loadingMore: false));
    }
  }

  Future<void> deleteTransaction(int id) async {
    await ref.read(transactionsRepositoryProvider).delete(id);
    await refresh();
  }
}

final transactionsListControllerProvider =
    AsyncNotifierProvider<TransactionsListController, TransactionsListState>(TransactionsListController.new);

/// Small, unfiltered feed for the dashboard's "recent transactions" card.
final recentTransactionsProvider = FutureProvider.autoDispose<List<Transaction>>((ref) async {
  final result = await ref.watch(transactionsRepositoryProvider).list(pageNumber: 1, pageSize: 6);
  return result.items;
});
