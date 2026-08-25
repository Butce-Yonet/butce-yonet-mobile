import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/models/currencies_provider.dart';
import '../../../core/models/currency.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/app_localizations.dart';
import '../../goals/application/goals_providers.dart';
import '../../goals/data/goal_models.dart';

class GoalsScreen extends ConsumerWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tab = ref.watch(goalsTabProvider);
    final goalsState = ref.watch(goalsControllerProvider);
    final metricsAsync = ref.watch(goalMetricsProvider);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.goalsTitle)),
      body: Column(
        children: [
          metricsAsync.when(
            data: (metrics) => Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(child: _MetricCard(label: l10n.goalsActive, value: '${metrics.activeGoalCount}')),
                  const SizedBox(width: 12),
                  Expanded(child: _MetricCard(label: l10n.goalsCompleted, value: '${metrics.completedGoalCount}')),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _MetricCard(
                      label: l10n.goalsSaved,
                      value: NumberFormat.compact(locale: locale).format(metrics.totalSavedAmount),
                    ),
                  ),
                ],
              ),
            ),
            loading: () => const Padding(padding: EdgeInsets.all(16), child: LinearProgressIndicator()),
            error: (e, _) => const SizedBox.shrink(),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SegmentedButton<GoalsTab>(
              segments: [
                ButtonSegment(value: GoalsTab.active, label: Text(l10n.goalsActive)),
                ButtonSegment(value: GoalsTab.completed, label: Text(l10n.goalsCompleted)),
              ],
              selected: {tab},
              onSelectionChanged: (selection) => ref.read(goalsTabProvider.notifier).state = selection.first,
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: AsyncValueView(
              value: goalsState,
              onRetry: () => ref.read(goalsControllerProvider.notifier).refresh(),
              data: (goals) {
                if (goals.isEmpty) {
                  return EmptyView(message: l10n.goalsEmpty, icon: Icons.flag_outlined);
                }
                return RefreshIndicator(
                  onRefresh: () => ref.read(goalsControllerProvider.notifier).refresh(),
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                    itemCount: goals.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) => _GoalCard(goal: goals[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _openForm(BuildContext context) {
    showModalBottomSheet<void>(context: context, isScrollControlled: true, builder: (context) => const _GoalFormSheet());
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Column(
          children: [
            Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 2),
            Text(label, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _GoalCard extends ConsumerWidget {
  const _GoalCard({required this.goal});
  final Goal goal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final progress = (goal.progressPercent / 100).clamp(0.0, 1.0);
    final format = NumberFormat.decimalPatternDigits(locale: locale, decimalDigits: 2);
    final currencySymbol = goal.currency?.symbol ?? '';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(goal.name, style: Theme.of(context).textTheme.titleMedium)),
                PopupMenuButton<String>(
                  onSelected: (action) {
                    if (action == 'edit') {
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        builder: (context) => _GoalFormSheet(goal: goal),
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
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                color: goal.isCompleted ? Colors.green : Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${format.format(goal.currentAmount)} / ${format.format(goal.targetAmount)} $currencySymbol',
                    style: Theme.of(context).textTheme.bodySmall),
                Text('%${goal.progressPercent.toStringAsFixed(0)}', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
            if (goal.deadline != null) ...[
              const SizedBox(height: 4),
              Text(l10n.goalsDeadline(DateFormat('d MMM yyyy', locale).format(goal.deadline!)),
                  style: Theme.of(context).textTheme.bodySmall),
            ],
            if (!goal.isCompleted) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _openContribute(context, ref),
                  icon: const Icon(Icons.add_card_outlined, size: 18),
                  label: Text(l10n.goalsContribute),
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
        title: Text(l10n.goalsDeleteTitle),
        content: Text(l10n.goalsDeleteConfirm(goal.name)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.commonCancel)),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(goalsControllerProvider.notifier).delete(goal.id);
            },
            child: Text(l10n.commonDelete),
          ),
        ],
      ),
    );
  }

  void _openContribute(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.goalsContributeTitle),
        content: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(labelText: l10n.goalsContributeAmount),
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.commonCancel)),
          TextButton(
            onPressed: () {
              final amount = double.tryParse(controller.text.replaceAll(',', '.'));
              if (amount == null || amount <= 0) return;
              Navigator.pop(context);
              ref.read(goalsControllerProvider.notifier).contribute(goalId: goal.id, amount: amount);
            },
            child: Text(l10n.commonAdd),
          ),
        ],
      ),
    );
  }
}

class _GoalFormSheet extends ConsumerStatefulWidget {
  const _GoalFormSheet({this.goal});
  final Goal? goal;

  @override
  ConsumerState<_GoalFormSheet> createState() => _GoalFormSheetState();
}

class _GoalFormSheetState extends ConsumerState<_GoalFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _nameController = TextEditingController(text: widget.goal?.name ?? '');
  late final _targetController =
      TextEditingController(text: widget.goal?.targetAmount.toStringAsFixed(2) ?? '');
  Currency? _currency;
  DateTime? _deadline;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _currency = widget.goal?.currency;
    _deadline = widget.goal?.deadline;
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false) || _currency == null) return;
    setState(() => _saving = true);
    try {
      final amount = double.parse(_targetController.text.replaceAll(',', '.'));
      final controller = ref.read(goalsControllerProvider.notifier);
      if (widget.goal == null) {
        await controller.create(name: _nameController.text.trim(), targetAmount: amount, currencyId: _currency!.id, deadline: _deadline);
      } else {
        await controller.updateGoal(
            id: widget.goal!.id, name: _nameController.text.trim(), targetAmount: amount, currencyId: _currency!.id, deadline: _deadline);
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.goal == null ? l10n.goalsFormNewTitle : l10n.goalsFormEditTitle, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(labelText: l10n.goalsFormNameLabel),
              validator: (v) => (v == null || v.trim().isEmpty) ? l10n.goalsFormNameRequired : null,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    controller: _targetController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(labelText: l10n.goalsFormTargetLabel),
                    validator: (v) {
                      final parsed = double.tryParse((v ?? '').replaceAll(',', '.'));
                      return (parsed == null || parsed <= 0) ? l10n.goalsFormTargetInvalid : null;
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
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.event_outlined),
              title: Text(_deadline == null ? l10n.goalsFormDeadlineLabel : DateFormat('d MMMM yyyy', locale).format(_deadline!)),
              trailing: _deadline != null
                  ? IconButton(icon: const Icon(Icons.clear), onPressed: () => setState(() => _deadline = null))
                  : null,
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _deadline ?? DateTime.now().add(const Duration(days: 30)),
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2100),
                );
                if (picked != null) setState(() => _deadline = picked);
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
    );
  }
}
