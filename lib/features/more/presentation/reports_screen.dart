import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/i18n/enum_labels.dart';
import '../../../core/models/transaction_type.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/app_localizations.dart';
import '../../labels/application/labels_providers.dart';
import '../../reports/application/reports_providers.dart';
import '../../reports/data/reports_models.dart';

const _donutColors = [
  Color(0xFF7366FF), Color(0xFFF97316), Color(0xFF22C55E), Color(0xFF06B6D4),
  Color(0xFFEC4899), Color(0xFFEAB308), Color(0xFF6366F1), Color(0xFFEF4444),
  Color(0xFF14B8A6), Color(0xFFA855F7),
];

class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preset = ref.watch(reportRangePresetProvider);
    final summaryAsync = ref.watch(periodSummaryProvider);
    final spendingAsync = ref.watch(categorySpendingProvider);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.reportsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SegmentedButton<ReportRangePreset>(
            segments: [
              ButtonSegment(value: ReportRangePreset.thisMonth, label: Text(l10n.reportsThisMonth)),
              ButtonSegment(value: ReportRangePreset.lastMonth, label: Text(l10n.reportsLastMonth)),
              ButtonSegment(value: ReportRangePreset.last30Days, label: Text(l10n.reportsLast30Days)),
            ],
            selected: {preset},
            onSelectionChanged: (selection) => ref.read(reportRangePresetProvider.notifier).state = selection.first,
          ),
          const SizedBox(height: 20),
          Text(l10n.reportsPeriodSummaryTitle, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          summaryAsync.when(
            data: (summary) => _SummarySection(summary: summary, locale: locale),
            loading: () => const Padding(padding: EdgeInsets.symmetric(vertical: 32), child: LoadingView()),
            error: (e, _) => ErrorView(message: e.toString()),
          ),
          const SizedBox(height: 24),
          Text(l10n.reportsCategorySpendingTitle, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          spendingAsync.when(
            data: (report) {
              if (report.items.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: EmptyView(message: l10n.reportsNoExpenseThisPeriod, icon: Icons.pie_chart_outline),
                );
              }
              return Column(
                children: [
                  SizedBox(
                    height: 180,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 2,
                        centerSpaceRadius: 48,
                        sections: [
                          for (var i = 0; i < report.items.length; i++)
                            PieChartSectionData(
                              value: report.items[i].amount,
                              color: _donutColors[i % _donutColors.length],
                              title: '',
                              radius: 28,
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...List.generate(report.items.length, (i) {
                    final item = report.items[i];
                    final change = item.previousAmount > 0
                        ? ((item.amount - item.previousAmount) / item.previousAmount) * 100
                        : null;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          Container(width: 10, height: 10, decoration: BoxDecoration(color: _donutColors[i % _donutColors.length], shape: BoxShape.circle)),
                          const SizedBox(width: 10),
                          Expanded(child: Text(item.categoryName, overflow: TextOverflow.ellipsis)),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                NumberFormat.decimalPatternDigits(locale: locale, decimalDigits: 2).format(item.amount),
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                              if (change != null)
                                Text(
                                  '${change >= 0 ? '+' : ''}${change.toStringAsFixed(0)}%',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: change >= 0 ? colorScheme.expense : colorScheme.income,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              );
            },
            loading: () => const Padding(padding: EdgeInsets.symmetric(vertical: 24), child: LoadingView()),
            error: (e, _) => ErrorView(message: e.toString()),
          ),
          const SizedBox(height: 24),
          const _DetailedReportSection(),
        ],
      ),
    );
  }
}

class _SummarySection extends StatelessWidget {
  const _SummarySection({required this.summary, required this.locale});

  final PeriodSummaryReport summary;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final format = NumberFormat.decimalPatternDigits(locale: locale, decimalDigits: 2);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.reportsIncome, style: Theme.of(context).textTheme.bodySmall),
                  Text(format.format(summary.totalIncome), style: TextStyle(color: colorScheme.income, fontWeight: FontWeight.w600, fontSize: 16)),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.reportsExpense, style: Theme.of(context).textTheme.bodySmall),
                  Text(format.format(summary.totalExpense), style: TextStyle(color: colorScheme.expense, fontWeight: FontWeight.w600, fontSize: 16)),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.reportsNet, style: Theme.of(context).textTheme.bodySmall),
                  Text(
                    format.format(summary.netBalance),
                    style: TextStyle(
                      color: summary.netBalance >= 0 ? colorScheme.income : colorScheme.expense,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Mirrors the web "Detaylı Rapor" widget: a categorized / uncategorized
/// toggle over a type + label filter, rendered as a table (chart mode from
/// the web version is skipped here — a mobile table is more legible at this
/// width than a bar/donut chart with this many categories).
class _DetailedReportSection extends ConsumerWidget {
  const _DetailedReportSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tab = ref.watch(detailedReportTabProvider);
    final type = ref.watch(detailedReportTypeProvider);
    final labelId = ref.watch(detailedReportLabelIdProvider);
    final labelsAsync = ref.watch(labelsControllerProvider);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.reportsDetailedTitle, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            SegmentedButton<DetailedReportTab>(
              segments: [
                ButtonSegment(value: DetailedReportTab.categorized, label: Text(l10n.reportsCategorizedTab)),
                ButtonSegment(value: DetailedReportTab.nonCategorized, label: Text(l10n.reportsNonCategorizedTab)),
              ],
              selected: {tab},
              onSelectionChanged: (selection) => ref.read(detailedReportTabProvider.notifier).state = selection.first,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                DropdownMenu<TransactionType>(
                  initialSelection: type,
                  label: Text(l10n.reportsFilterType),
                  dropdownMenuEntries: TransactionType.values
                      .where((t) => t != TransactionType.saving)
                      .map((t) => DropdownMenuEntry(value: t, label: t.label(l10n)))
                      .toList(),
                  onSelected: (value) {
                    if (value != null) ref.read(detailedReportTypeProvider.notifier).state = value;
                  },
                ),
                if (tab == DetailedReportTab.categorized)
                  labelsAsync.when(
                    data: (labels) => DropdownMenu<int?>(
                      initialSelection: labelId,
                      label: Text(l10n.reportsFilterLabel),
                      dropdownMenuEntries: [
                        DropdownMenuEntry(value: null, label: l10n.commonAll),
                        ...labels.map((label) => DropdownMenuEntry(value: label.id, label: label.name)),
                      ],
                      onSelected: (value) => ref.read(detailedReportLabelIdProvider.notifier).state = value,
                    ),
                    loading: () => const SizedBox.shrink(),
                    error: (e, _) => const SizedBox.shrink(),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            if (tab == DetailedReportTab.categorized) const _CategorizedTable() else const _NonCategorizedTable(),
          ],
        ),
      ),
    );
  }
}

class _CategorizedTable extends ConsumerWidget {
  const _CategorizedTable();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemsAsync = ref.watch(categorizedReportProvider);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();

    return itemsAsync.when(
      data: (items) {
        if (items.isEmpty) {
          return Padding(padding: const EdgeInsets.symmetric(vertical: 16), child: EmptyView(message: l10n.reportsNoData, icon: Icons.table_rows_outlined));
        }
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columns: [
              DataColumn(label: Text(l10n.reportsColumnTerm)),
              DataColumn(label: Text(l10n.reportsColumnLabel)),
              DataColumn(label: Text(l10n.reportsColumnAmount), numeric: true),
            ],
            rows: items
                .map((item) => DataRow(cells: [
                      DataCell(Text(DateFormat('MMM yyyy', locale).format(item.term))),
                      DataCell(_LabelBadge(name: item.userLabel?.name ?? l10n.reportsNoLabel, colorCode: item.userLabel?.colorCode)),
                      DataCell(Text(item.currency?.format(item.amount) ?? item.amount.toStringAsFixed(2))),
                    ]))
                .toList(),
          ),
        );
      },
      loading: () => const Padding(padding: EdgeInsets.symmetric(vertical: 24), child: LoadingView()),
      error: (e, _) => ErrorView(message: e.toString()),
    );
  }
}

class _NonCategorizedTable extends ConsumerWidget {
  const _NonCategorizedTable();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemsAsync = ref.watch(nonCategorizedReportProvider);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();

    return itemsAsync.when(
      data: (items) {
        if (items.isEmpty) {
          return Padding(padding: const EdgeInsets.symmetric(vertical: 16), child: EmptyView(message: l10n.reportsNoData, icon: Icons.table_rows_outlined));
        }
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columns: [
              DataColumn(label: Text(l10n.reportsColumnTerm)),
              DataColumn(label: Text(l10n.reportsColumnCurrency)),
              DataColumn(label: Text(l10n.reportsColumnAmount), numeric: true),
            ],
            rows: items
                .map((item) => DataRow(cells: [
                      DataCell(Text(DateFormat('MMM yyyy', locale).format(item.term))),
                      DataCell(Text(item.currency?.code ?? '')),
                      DataCell(Text(item.currency?.format(item.amount) ?? item.amount.toStringAsFixed(2))),
                    ]))
                .toList(),
          ),
        );
      },
      loading: () => const Padding(padding: EdgeInsets.symmetric(vertical: 24), child: LoadingView()),
      error: (e, _) => ErrorView(message: e.toString()),
    );
  }
}

class _LabelBadge extends StatelessWidget {
  const _LabelBadge({required this.name, this.colorCode});

  final String name;
  final String? colorCode;

  @override
  Widget build(BuildContext context) {
    if (colorCode == null) {
      return Text(name, style: TextStyle(color: Theme.of(context).colorScheme.outline));
    }
    final color = Color(int.parse('FF${colorCode!.replaceFirst('#', '')}', radix: 16));
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(8)),
      child: Text(name, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
    );
  }
}
