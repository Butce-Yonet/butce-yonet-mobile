import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/i18n/enum_labels.dart';
import '../../../core/models/currencies_provider.dart';
import '../../../core/models/currency.dart';
import '../../../core/models/recurring_interval.dart';
import '../../../core/models/transaction_type.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/app_localizations.dart';
import '../../recurring/application/recurring_providers.dart';
import '../../recurring/data/recurring_transaction_model.dart';

class RecurringScreen extends ConsumerWidget {
  const RecurringScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(recurringControllerProvider);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.recurringTitle)),
      body: AsyncValueView(
        value: state,
        onRetry: () => ref.read(recurringControllerProvider.notifier).refresh(),
        data: (items) {
          if (items.isEmpty) {
            return EmptyView(message: l10n.recurringEmpty, icon: Icons.repeat);
          }
          return RefreshIndicator(
            onRefresh: () => ref.read(recurringControllerProvider.notifier).refresh(),
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) => _RecurringCard(item: items[index]),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (context) => const _RecurringFormSheet(),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _RecurringCard extends ConsumerWidget {
  const _RecurringCard({required this.item});
  final RecurringTransaction item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transaction = item.transaction;
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(item.name, style: Theme.of(context).textTheme.titleMedium)),
                PopupMenuButton<String>(
                  onSelected: (action) {
                    if (action == 'edit') {
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        builder: (context) => _RecurringFormSheet(item: item),
                      );
                    }
                    if (action == 'delete') _confirmDelete(context, ref);
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(value: 'edit', child: Text(l10n.commonEdit)),
                    PopupMenuItem(value: 'delete', child: Text(l10n.commonDelete)),
                  ],
                ),
              ],
            ),
            Text(item.frequency.label(l10n), style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 8),
            if (transaction != null)
              Text(
                transaction.currency?.format(transaction.amount) ?? transaction.amount.toStringAsFixed(2),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            if (item.nextOccurrence != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(l10n.recurringNextOccurrence(DateFormat('d MMM yyyy', locale).format(item.nextOccurrence!)),
                    style: Theme.of(context).textTheme.bodySmall),
              ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.recurringDeleteTitle),
        content: Text(l10n.recurringDeleteConfirm(item.name)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.commonCancel)),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(recurringControllerProvider.notifier).delete(item.id);
            },
            child: Text(l10n.commonDelete),
          ),
        ],
      ),
    );
  }
}

class _RecurringFormSheet extends ConsumerStatefulWidget {
  const _RecurringFormSheet({this.item});
  final RecurringTransaction? item;

  @override
  ConsumerState<_RecurringFormSheet> createState() => _RecurringFormSheetState();
}

class _RecurringFormSheetState extends ConsumerState<_RecurringFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _nameController = TextEditingController(text: widget.item?.name ?? '');
  late final _descriptionController = TextEditingController(text: widget.item?.description ?? '');
  late final _amountController =
      TextEditingController(text: widget.item?.transaction?.amount.toStringAsFixed(2) ?? '');
  late final _intervalController = TextEditingController(text: widget.item?.interval?.toString() ?? '1');
  Currency? _currency;
  TransactionType _type = TransactionType.expense;
  DateTime _startDate = DateTime.now();
  DateTime? _endDate;
  RecurringInterval _frequency = RecurringInterval.monthly;
  bool _saving = false;

  bool get isEditing => widget.item != null;

  @override
  void initState() {
    super.initState();
    _currency = widget.item?.transaction?.currency;
    _type = widget.item?.transaction?.transactionType ?? TransactionType.expense;
    _startDate = widget.item?.startDate ?? DateTime.now();
    _endDate = widget.item?.endDate;
    _frequency = widget.item?.frequency ?? RecurringInterval.monthly;
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);
    try {
      final interval = _frequency.needsIntervalNumber ? int.tryParse(_intervalController.text) : null;
      final controller = ref.read(recurringControllerProvider.notifier);
      if (isEditing) {
        await controller.updateRecurring(
          id: widget.item!.id,
          name: _nameController.text.trim(),
          description: _descriptionController.text.trim(),
          startDate: _startDate,
          endDate: _endDate,
          frequency: _frequency,
          interval: interval,
        );
      } else {
        final amount = double.parse(_amountController.text.replaceAll(',', '.'));
        if (_currency == null) throw Exception(AppLocalizations.of(context).transactionFormSelectCurrency);
        await controller.create(
          name: _nameController.text.trim(),
          description: _descriptionController.text.trim(),
          startDate: _startDate,
          endDate: _endDate,
          frequency: _frequency,
          interval: interval,
          transactionName: _nameController.text.trim(),
          amount: amount,
          currencyId: _currency!.id,
          transactionType: _type,
          transactionDate: _startDate,
        );
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final currenciesAsync = ref.watch(currenciesProvider);
    ref.listen(defaultCurrencyProvider, (previous, next) => _currency ??= next);

    return Padding(
      padding: EdgeInsets.only(left: 20, right: 20, top: 20, bottom: MediaQuery.of(context).viewInsets.bottom + 20),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(isEditing ? l10n.recurringFormEditTitle : l10n.recurringFormNewTitle, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: l10n.recurringFormNameLabel),
                validator: (v) => (v == null || v.trim().isEmpty) ? l10n.recurringFormNameRequired : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descriptionController,
                decoration: InputDecoration(labelText: l10n.recurringFormDescriptionLabel),
              ),
              if (!isEditing) ...[
                const SizedBox(height: 12),
                SegmentedButton<TransactionType>(
                  segments: [
                    ButtonSegment(value: TransactionType.expense, label: Text(TransactionType.expense.label(l10n))),
                    ButtonSegment(value: TransactionType.income, label: Text(TransactionType.income.label(l10n))),
                  ],
                  selected: {_type},
                  onSelectionChanged: (s) => setState(() => _type = s.first),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextFormField(
                        controller: _amountController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: InputDecoration(labelText: l10n.recurringFormAmountLabel),
                        validator: (v) {
                          final parsed = double.tryParse((v ?? '').replaceAll(',', '.'));
                          return (parsed == null || parsed <= 0) ? l10n.recurringFormAmountRequired : null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: currenciesAsync.when(
                        data: (currencies) => DropdownButtonFormField<Currency>(
                          initialValue: currencies.contains(_currency) ? _currency : null,
                          decoration: InputDecoration(labelText: l10n.transactionFormCurrencyLabel),
                          items: currencies.map((c) => DropdownMenuItem(value: c, child: Text(c.code))).toList(),
                          onChanged: (v) => setState(() => _currency = v),
                        ),
                        loading: () => const LinearProgressIndicator(),
                        error: (e, _) => Text('$e'),
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 12),
              DropdownButtonFormField<RecurringInterval>(
                initialValue: _frequency,
                decoration: InputDecoration(labelText: l10n.recurringFormFrequencyLabel),
                items: RecurringInterval.values.map((f) => DropdownMenuItem(value: f, child: Text(f.label(l10n)))).toList(),
                onChanged: (v) => setState(() => _frequency = v ?? _frequency),
              ),
              if (_frequency.needsIntervalNumber) ...[
                const SizedBox(height: 12),
                TextFormField(
                  controller: _intervalController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: _frequency.intervalNumberLabel(l10n)),
                ),
              ],
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.event_outlined),
                title: Text(l10n.recurringFormStartDate(DateFormat('d MMMM yyyy', locale).format(_startDate))),
                onTap: () async {
                  final picked = await showDatePicker(context: context, initialDate: _startDate, firstDate: DateTime(2020), lastDate: DateTime(2100));
                  if (picked != null) setState(() => _startDate = picked);
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.event_busy_outlined),
                title: Text(_endDate == null ? l10n.recurringFormEndDateOptional : l10n.recurringFormEndDate(DateFormat('d MMMM yyyy', locale).format(_endDate!))),
                trailing: _endDate != null ? IconButton(icon: const Icon(Icons.clear), onPressed: () => setState(() => _endDate = null)) : null,
                onTap: () async {
                  final picked = await showDatePicker(context: context, initialDate: _endDate ?? _startDate, firstDate: DateTime(2020), lastDate: DateTime(2100));
                  if (picked != null) setState(() => _endDate = picked);
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : Text(l10n.commonSave),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
