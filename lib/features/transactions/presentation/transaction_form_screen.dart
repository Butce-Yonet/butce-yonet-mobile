import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/models/currencies_provider.dart';
import '../../../core/models/currency.dart';
import '../../../core/models/transaction_type.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/app_localizations.dart';
import '../../labels/application/labels_providers.dart';
import '../application/transactions_providers.dart';

/// Single-item create/edit form. The API supports batch creation, but a
/// mobile "add transaction" flow is naturally one-at-a-time.
class TransactionFormScreen extends ConsumerStatefulWidget {
  const TransactionFormScreen({super.key, this.transactionId});

  final int? transactionId;

  @override
  ConsumerState<TransactionFormScreen> createState() => _TransactionFormScreenState();
}

class _TransactionFormScreenState extends ConsumerState<TransactionFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _amountController = TextEditingController();

  TransactionType _type = TransactionType.expense;
  DateTime _date = DateTime.now();
  Currency? _currency;
  final Set<int> _selectedLabelIds = {};
  bool _loading = false;
  bool _initialized = false;

  bool get isEditing => widget.transactionId != null;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _loadExisting() async {
    if (!isEditing || _initialized) return;
    _initialized = true;
    setState(() => _loading = true);
    try {
      final transaction = await ref.read(transactionsRepositoryProvider).getById(widget.transactionId!);
      _nameController.text = transaction.name;
      _descriptionController.text = transaction.description;
      _amountController.text = transaction.amount.toStringAsFixed(2);
      _type = transaction.transactionType;
      _date = transaction.transactionDate;
      _currency = transaction.currency;
      _selectedLabelIds.addAll(transaction.labels.map((l) => l.id));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_currency == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).transactionFormSelectCurrency)));
      return;
    }
    setState(() => _loading = true);
    try {
      final amount = double.parse(_amountController.text.replaceAll(',', '.'));
      final repo = ref.read(transactionsRepositoryProvider);
      if (isEditing) {
        await repo.update(
          transactionId: widget.transactionId!,
          name: _nameController.text.trim(),
          description: _descriptionController.text.trim(),
          amount: amount,
          currencyId: _currency!.id,
          transactionType: _type,
          transactionDate: _date,
          labelIds: _selectedLabelIds.toList(),
        );
      } else {
        await repo.create(
          name: _nameController.text.trim(),
          description: _descriptionController.text.trim(),
          amount: amount,
          currencyId: _currency!.id,
          transactionType: _type,
          transactionDate: _date,
          labelIds: _selectedLabelIds.toList(),
        );
      }
      ref.read(transactionsListControllerProvider.notifier).refresh();
      ref.invalidate(recentTransactionsProvider);
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _delete() async {
    if (!isEditing) return;
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.transactionFormDeleteTitle),
        content: Text(l10n.transactionFormDeleteConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l10n.commonCancel)),
          TextButton(onPressed: () => Navigator.pop(context, true), child: Text(l10n.commonDelete)),
        ],
      ),
    );
    if (confirmed != true) return;
    setState(() => _loading = true);
    try {
      await ref.read(transactionsRepositoryProvider).delete(widget.transactionId!);
      ref.read(transactionsListControllerProvider.notifier).refresh();
      ref.invalidate(recentTransactionsProvider);
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isEditing && !_initialized) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _loadExisting());
    }

    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final currenciesAsync = ref.watch(currenciesProvider);
    ref.listen(defaultCurrencyProvider, (previous, next) {
      _currency ??= next;
    });
    final labelsAsync = ref.watch(labelsControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? l10n.transactionFormEditTitle : l10n.transactionFormNewTitle),
        actions: [
          if (isEditing) IconButton(icon: const Icon(Icons.delete_outline), onPressed: _loading ? null : _delete),
        ],
      ),
      body: _loading && isEditing && !_initialized
          ? const LoadingView()
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  SegmentedButton<TransactionType>(
                    segments: [
                      ButtonSegment(value: TransactionType.expense, label: Text(l10n.transactionFormExpense), icon: const Icon(Icons.arrow_downward)),
                      ButtonSegment(value: TransactionType.income, label: Text(l10n.transactionFormIncome), icon: const Icon(Icons.arrow_upward)),
                    ],
                    selected: {_type},
                    onSelectionChanged: (selection) => setState(() => _type = selection.first),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(labelText: l10n.transactionFormNameLabel),
                    validator: (value) => (value == null || value.trim().isEmpty) ? l10n.transactionFormNameRequired : null,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          controller: _amountController,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          decoration: InputDecoration(labelText: l10n.transactionFormAmountLabel),
                          validator: (value) {
                            final parsed = double.tryParse((value ?? '').replaceAll(',', '.'));
                            if (parsed == null || parsed <= 0) return l10n.transactionFormAmountInvalid;
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: currenciesAsync.when(
                          data: (currencies) => DropdownButtonFormField<Currency>(
                            initialValue: currencies.contains(_currency) ? _currency : null,
                            decoration: InputDecoration(labelText: l10n.transactionFormCurrencyLabel),
                            items: currencies
                                .map((c) => DropdownMenuItem(value: c, child: Text(c.code)))
                                .toList(),
                            onChanged: (value) => setState(() => _currency = value),
                          ),
                          loading: () => const Padding(
                            padding: EdgeInsets.only(top: 12),
                            child: LinearProgressIndicator(),
                          ),
                          error: (e, _) => Text('${l10n.commonError}: $e'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.calendar_today_outlined),
                    title: Text(DateFormat('d MMMM yyyy, HH:mm', locale).format(_date)),
                    onTap: () async {
                      final pickedDate = await showDatePicker(
                        context: context,
                        initialDate: _date,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2100),
                      );
                      if (pickedDate == null || !context.mounted) return;
                      final pickedTime = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(_date));
                      setState(() {
                        _date = DateTime(
                          pickedDate.year,
                          pickedDate.month,
                          pickedDate.day,
                          pickedTime?.hour ?? _date.hour,
                          pickedTime?.minute ?? _date.minute,
                        );
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _descriptionController,
                    decoration: InputDecoration(labelText: l10n.transactionFormDescriptionLabel),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 16),
                  Text(l10n.transactionFormLabelsTitle, style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 8),
                  labelsAsync.when(
                    data: (labels) => labels.isEmpty
                        ? Text(l10n.transactionFormNoLabels)
                        : Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: labels.map((label) {
                              final selected = _selectedLabelIds.contains(label.id);
                              return FilterChip(
                                label: Text(label.name),
                                selected: selected,
                                selectedColor: label.color.withValues(alpha: 0.2),
                                onSelected: (value) => setState(() {
                                  value ? _selectedLabelIds.add(label.id) : _selectedLabelIds.remove(label.id);
                                }),
                              );
                            }).toList(),
                          ),
                    loading: () => const LinearProgressIndicator(),
                    error: (e, _) => Text('${l10n.commonError}: $e'),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _loading ? null : _submit,
                    child: _loading
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                        : Text(isEditing ? l10n.transactionFormSave : l10n.transactionFormAdd),
                  ),
                ],
              ),
            ),
    );
  }
}
