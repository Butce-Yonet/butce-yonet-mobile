import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/i18n/enum_labels.dart';
import '../../../core/models/currencies_provider.dart';
import '../../../core/models/currency.dart';
import '../../../core/models/recurring_interval.dart';
import '../../../core/models/subscription_status.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/app_localizations.dart';
import '../../subscriptions/application/subscriptions_providers.dart';
import '../../subscriptions/data/subscription_model.dart';

class SubscriptionsScreen extends ConsumerWidget {
  const SubscriptionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statusFilter = ref.watch(subscriptionStatusFilterProvider);
    final subsState = ref.watch(subscriptionsControllerProvider);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.subscriptionsTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _StatusChip(label: l10n.subscriptionsAll, selected: statusFilter == null, onTap: () => ref.read(subscriptionStatusFilterProvider.notifier).state = null),
                  const SizedBox(width: 8),
                  for (final status in SubscriptionStatus.values) ...[
                    _StatusChip(
                      label: status.label(l10n),
                      selected: statusFilter == status,
                      onTap: () => ref.read(subscriptionStatusFilterProvider.notifier).state = status,
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
          ),
          Expanded(
            child: AsyncValueView(
              value: subsState,
              onRetry: () => ref.read(subscriptionsControllerProvider.notifier).refresh(),
              data: (subs) {
                if (subs.isEmpty) {
                  return EmptyView(message: l10n.subscriptionsEmpty, icon: Icons.subscriptions_outlined);
                }
                return RefreshIndicator(
                  onRefresh: () => ref.read(subscriptionsControllerProvider.notifier).refresh(),
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                    itemCount: subs.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) => _SubscriptionCard(subscription: subs[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (context) => const _SubscriptionFormSheet(),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label, required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(label: Text(label), selected: selected, onSelected: (_) => onTap());
  }
}

class _SubscriptionCard extends ConsumerWidget {
  const _SubscriptionCard({required this.subscription});
  final Subscription subscription;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final statusColor = switch (subscription.status) {
      SubscriptionStatus.overdue => colorScheme.expense,
      SubscriptionStatus.paid => colorScheme.income,
      _ => colorScheme.primary,
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(subscription.name, style: Theme.of(context).textTheme.titleMedium),
                ),
                if (subscription.status != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
                    child: Text(subscription.status!.label(l10n), style: TextStyle(color: statusColor, fontSize: 12, fontWeight: FontWeight.w600)),
                  ),
                PopupMenuButton<String>(
                  onSelected: (action) {
                    if (action == 'edit') {
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        builder: (context) => _SubscriptionFormSheet(subscription: subscription),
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
            const SizedBox(height: 4),
            Text(subscription.frequency.label(l10n), style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  subscription.amount != null ? (subscription.currency?.format(subscription.amount!) ?? subscription.amount!.toStringAsFixed(2)) : '—',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
                if (subscription.nextOccurrence != null)
                  Text(l10n.subscriptionsNextOccurrence(DateFormat('d MMM yyyy', locale).format(subscription.nextOccurrence!)),
                      style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
            if (subscription.status != SubscriptionStatus.paid || subscription.nextOccurrence != null) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _openPay(context, ref),
                  icon: const Icon(Icons.check_circle_outline, size: 18),
                  label: Text(l10n.subscriptionsMarkPaid),
                ),
              ),
            ],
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
        title: Text(l10n.subscriptionsDeleteTitle),
        content: Text(l10n.subscriptionsDeleteConfirm(subscription.name)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.commonCancel)),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(subscriptionsControllerProvider.notifier).delete(subscription.id);
            },
            child: Text(l10n.commonDelete),
          ),
        ],
      ),
    );
  }

  void _openPay(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController(text: subscription.amount?.toStringAsFixed(2) ?? '');
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.subscriptionsPayTitle),
        content: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(labelText: l10n.subscriptionsPayAmount),
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.commonCancel)),
          TextButton(
            onPressed: () {
              final amount = double.tryParse(controller.text.replaceAll(',', '.'));
              if (amount == null || amount <= 0 || subscription.currency == null) return;
              Navigator.pop(context);
              ref.read(subscriptionsControllerProvider.notifier).pay(
                    subscriptionId: subscription.id,
                    amount: amount,
                    currencyId: subscription.currency!.id,
                  );
            },
            child: Text(l10n.commonConfirm),
          ),
        ],
      ),
    );
  }
}

class _SubscriptionFormSheet extends ConsumerStatefulWidget {
  const _SubscriptionFormSheet({this.subscription});
  final Subscription? subscription;

  @override
  ConsumerState<_SubscriptionFormSheet> createState() => _SubscriptionFormSheetState();
}

class _SubscriptionFormSheetState extends ConsumerState<_SubscriptionFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _nameController = TextEditingController(text: widget.subscription?.name ?? '');
  late final _amountController = TextEditingController(text: widget.subscription?.amount?.toStringAsFixed(2) ?? '');
  late final _intervalController = TextEditingController(text: widget.subscription?.interval?.toString() ?? '1');
  Currency? _currency;
  DateTime _startDate = DateTime.now();
  RecurringInterval _frequency = RecurringInterval.monthly;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _currency = widget.subscription?.currency;
    _startDate = widget.subscription?.startDate ?? DateTime.now();
    _frequency = widget.subscription?.frequency ?? RecurringInterval.monthly;
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);
    try {
      final amount = double.tryParse(_amountController.text.replaceAll(',', '.'));
      final interval = _frequency.needsIntervalNumber ? int.tryParse(_intervalController.text) : null;
      final controller = ref.read(subscriptionsControllerProvider.notifier);
      if (widget.subscription == null) {
        await controller.create(
          name: _nameController.text.trim(),
          amount: amount,
          currencyId: _currency?.id,
          startDate: _startDate,
          frequency: _frequency,
          interval: interval,
        );
      } else {
        await controller.updateSubscription(
          id: widget.subscription!.id,
          name: _nameController.text.trim(),
          amount: amount,
          currencyId: _currency?.id,
          startDate: _startDate,
          frequency: _frequency,
          interval: interval,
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
              Text(widget.subscription == null ? l10n.subscriptionsFormNewTitle : l10n.subscriptionsFormEditTitle, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: l10n.subscriptionsFormNameLabel),
                validator: (v) => (v == null || v.trim().isEmpty) ? l10n.subscriptionsFormNameRequired : null,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextFormField(
                      controller: _amountController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(labelText: l10n.subscriptionsFormAmountLabel),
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
              const SizedBox(height: 12),
              DropdownButtonFormField<RecurringInterval>(
                initialValue: _frequency,
                decoration: InputDecoration(labelText: l10n.subscriptionsFormFrequencyLabel),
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
                title: Text(l10n.subscriptionsFormStartDate(DateFormat('d MMMM yyyy', locale).format(_startDate))),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _startDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) setState(() => _startDate = picked);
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
