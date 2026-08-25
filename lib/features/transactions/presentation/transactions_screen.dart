import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/i18n/enum_labels.dart';
import '../../../core/models/transaction_type.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/transaction_tile.dart';
import '../../../l10n/app_localizations.dart';
import '../application/transactions_providers.dart';
import '../data/transactions_repository.dart';

class TransactionsScreen extends ConsumerStatefulWidget {
  const TransactionsScreen({super.key});

  @override
  ConsumerState<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends ConsumerState<TransactionsScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels > _scrollController.position.maxScrollExtent - 200) {
        ref.read(transactionsListControllerProvider.notifier).loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final listState = ref.watch(transactionsListControllerProvider);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.transactionsTitle),
        actions: [
          IconButton(icon: const Icon(Icons.filter_list), onPressed: () => _openFilterSheet(context)),
        ],
      ),
      body: AsyncValueView(
        value: listState,
        onRetry: () => ref.read(transactionsListControllerProvider.notifier).refresh(),
        data: (state) {
          if (state.items.isEmpty) {
            return EmptyView(
              message: state.filter.isEmpty ? l10n.transactionsEmpty : l10n.transactionsEmptyFiltered,
              icon: Icons.receipt_long_outlined,
            );
          }
          return RefreshIndicator(
            onRefresh: () => ref.read(transactionsListControllerProvider.notifier).refresh(),
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: state.items.length + (state.hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index >= state.items.length) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
                  );
                }
                final transaction = state.items[index];
                return Dismissible(
                  key: ValueKey(transaction.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Theme.of(context).colorScheme.error,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  confirmDismiss: (_) => _confirmDelete(context),
                  onDismissed: (_) => ref.read(transactionsListControllerProvider.notifier).deleteTransaction(transaction.id),
                  child: TransactionTile(
                    transaction: transaction,
                    onTap: () => context.push('/transactions/${transaction.id}/edit'),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Future<bool> _confirmDelete(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.transactionsDeleteTitle),
        content: Text(l10n.transactionsDeleteConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l10n.commonCancel)),
          TextButton(onPressed: () => Navigator.pop(context, true), child: Text(l10n.commonDelete)),
        ],
      ),
    );
    return result ?? false;
  }

  void _openFilterSheet(BuildContext context) {
    final current = ref.read(transactionsListControllerProvider).valueOrNull?.filter ?? const TransactionsFilter();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => _FilterSheet(initial: current),
    );
  }
}

class _FilterSheet extends ConsumerStatefulWidget {
  const _FilterSheet({required this.initial});

  final TransactionsFilter initial;

  @override
  ConsumerState<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends ConsumerState<_FilterSheet> {
  late TransactionType? _type = widget.initial.transactionType;
  late final _nameController = TextEditingController(text: widget.initial.name ?? '');
  DateTime? _startTime;
  DateTime? _endTime;

  @override
  void initState() {
    super.initState();
    _startTime = widget.initial.startTime;
    _endTime = widget.initial.endTime;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.transactionsFilterTitle, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          TextField(
            controller: _nameController,
            decoration: InputDecoration(labelText: l10n.transactionsFilterName, prefixIcon: const Icon(Icons.search)),
          ),
          const SizedBox(height: 12),
          SegmentedButton<TransactionType?>(
            segments: [
              ButtonSegment(value: null, label: Text(l10n.commonAll)),
              ButtonSegment(value: TransactionType.income, label: Text(TransactionType.income.label(l10n))),
              ButtonSegment(value: TransactionType.expense, label: Text(TransactionType.expense.label(l10n))),
            ],
            selected: {_type},
            onSelectionChanged: (selection) => setState(() => _type = selection.first),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _startTime ?? DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) setState(() => _startTime = picked);
                  },
                  child: Text(_startTime == null ? l10n.transactionsFilterStart : '${_startTime!.day}/${_startTime!.month}/${_startTime!.year}'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _endTime ?? DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) setState(() => _endTime = picked);
                  },
                  child: Text(_endTime == null ? l10n.transactionsFilterEnd : '${_endTime!.day}/${_endTime!.month}/${_endTime!.year}'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    ref.read(transactionsListControllerProvider.notifier).applyFilter(const TransactionsFilter());
                    Navigator.pop(context);
                  },
                  child: Text(l10n.commonClear),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    ref.read(transactionsListControllerProvider.notifier).applyFilter(TransactionsFilter(
                          name: _nameController.text.trim(),
                          transactionType: _type,
                          startTime: _startTime,
                          endTime: _endTime,
                        ));
                    Navigator.pop(context);
                  },
                  child: Text(l10n.commonApply),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
