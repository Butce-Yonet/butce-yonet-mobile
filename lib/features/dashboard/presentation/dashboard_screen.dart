import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/transaction_tile.dart';
import '../../../l10n/app_localizations.dart';
import '../../reports/application/reports_providers.dart';
import '../../reports/data/reports_models.dart';
import '../../transactions/application/transactions_providers.dart';

const _donutColors = [
  Color(0xFF7366FF), Color(0xFFF97316), Color(0xFF22C55E), Color(0xFF06B6D4),
  Color(0xFFEC4899), Color(0xFFEAB308), Color(0xFF6366F1), Color(0xFFEF4444),
];

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).valueOrNull;
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();

    return Scaffold(
      appBar: AppBar(
        title: Text(user == null ? l10n.dashboardTitle : l10n.dashboardGreeting(user.firstName)),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(dashboardPeriodSummaryProvider);
          ref.invalidate(dashboardCategorySpendingProvider);
          ref.invalidate(recentTransactionsProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(DateFormat('MMMM yyyy', locale).format(DateTime.now()), style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            const _PeriodSummaryCard(),
            const SizedBox(height: 16),
            const _CategorySpendingCard(),
            const SizedBox(height: 16),
            _RecentTransactionsCard(),
          ],
        ),
      ),
    );
  }
}

class _PeriodSummaryCard extends ConsumerWidget {
  const _PeriodSummaryCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaryAsync = ref.watch(dashboardPeriodSummaryProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();

    return summaryAsync.when(
      data: (summary) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.dashboardNetBalanceThisMonth, style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 4),
              Text(
                _formatAmount(summary.netBalance, summary.currency?.symbol ?? '₺', locale),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: summary.netBalance >= 0 ? colorScheme.income : colorScheme.expense,
                    ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _SummaryStat(
                      label: l10n.dashboardIncome,
                      amount: summary.totalIncome,
                      changePercent: summary.incomeChangePercent,
                      color: colorScheme.income,
                      icon: Icons.arrow_upward,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SummaryStat(
                      label: l10n.dashboardExpense,
                      amount: summary.totalExpense,
                      changePercent: summary.expenseChangePercent,
                      color: colorScheme.expense,
                      icon: Icons.arrow_downward,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      loading: () => const Card(child: Padding(padding: EdgeInsets.all(32), child: LoadingView())),
      error: (e, _) => Card(
        child: Padding(padding: const EdgeInsets.all(16), child: ErrorView(message: e.toString())),
      ),
    );
  }

  String _formatAmount(double amount, String symbol, String locale) {
    final formatted = NumberFormat.decimalPatternDigits(locale: locale, decimalDigits: 2).format(amount);
    return '$formatted $symbol';
  }
}

class _SummaryStat extends StatelessWidget {
  const _SummaryStat({
    required this.label,
    required this.amount,
    required this.changePercent,
    required this.color,
    required this.icon,
  });

  final String label;
  final double amount;
  final double? changePercent;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: 6),
              Text(label, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            NumberFormat.decimalPatternDigits(locale: locale, decimalDigits: 2).format(amount),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          if (changePercent != null)
            Text(
              AppLocalizations.of(context).dashboardChangeVsLastMonth(
                '${changePercent! >= 0 ? '+' : ''}${changePercent!.toStringAsFixed(1)}%',
              ),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.outline),
            ),
        ],
      ),
    );
  }
}

class _CategorySpendingCard extends ConsumerWidget {
  const _CategorySpendingCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spendingAsync = ref.watch(dashboardCategorySpendingProvider);
    final l10n = AppLocalizations.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.dashboardCategorySpending, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            spendingAsync.when(
              data: (report) {
                if (report.items.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: EmptyView(message: l10n.dashboardNoExpenseThisMonth, icon: Icons.pie_chart_outline),
                  );
                }
                final top = report.items.take(6).toList();
                return _CategoryDonut(items: top, total: report.generalTotalAmount);
              },
              loading: () => const Padding(padding: EdgeInsets.symmetric(vertical: 32), child: LoadingView()),
              error: (e, _) => ErrorView(message: e.toString()),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryDonut extends StatelessWidget {
  const _CategoryDonut({required this.items, required this.total});

  final List<CategorySpendingItem> items;
  final double total;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 140,
          width: 140,
          child: PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 40,
              sections: [
                for (var i = 0; i < items.length; i++)
                  PieChartSectionData(
                    value: items[i].amount,
                    color: _donutColors[i % _donutColors.length],
                    title: '',
                    radius: 24,
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < items.length; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    children: [
                      Container(width: 8, height: 8, decoration: BoxDecoration(color: _donutColors[i % _donutColors.length], shape: BoxShape.circle)),
                      const SizedBox(width: 6),
                      Expanded(child: Text(items[i].categoryName, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall)),
                      Text('%${items[i].percentage.toStringAsFixed(0)}', style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RecentTransactionsCard extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recentAsync = ref.watch(recentTransactionsProvider);
    final l10n = AppLocalizations.of(context);

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 8, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(l10n.dashboardRecentTransactions, style: Theme.of(context).textTheme.titleMedium),
                TextButton(onPressed: () => context.go('/transactions'), child: Text(l10n.dashboardViewAll)),
              ],
            ),
          ),
          recentAsync.when(
            data: (items) {
              if (items.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: EmptyView(message: l10n.dashboardNoTransactions, icon: Icons.receipt_long_outlined),
                );
              }
              return Column(
                children: items.map((t) => TransactionTile(transaction: t)).toList(),
              );
            },
            loading: () => const Padding(padding: EdgeInsets.symmetric(vertical: 24), child: LoadingView()),
            error: (e, _) => Padding(padding: const EdgeInsets.all(16), child: ErrorView(message: e.toString())),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
