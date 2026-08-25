import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/transaction_tile.dart';
import '../../../l10n/app_localizations.dart';
import '../application/calendar_providers.dart';

class CalendarScreen extends ConsumerWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final focusedMonth = ref.watch(focusedMonthProvider);
    final selectedDay = ref.watch(selectedDayProvider);
    final monthAsync = ref.watch(calendarMonthProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.calendarTitle)),
      body: Column(
        children: [
          TableCalendar<void>(
            locale: locale,
            firstDay: DateTime(2020, 1, 1),
            lastDay: DateTime(2100, 12, 31),
            focusedDay: focusedMonth,
            currentDay: DateTime.now(),
            calendarFormat: CalendarFormat.month,
            headerStyle: const HeaderStyle(formatButtonVisible: false, titleCentered: true),
            selectedDayPredicate: (day) => selectedDay != null && isSameDay(day, selectedDay),
            onDaySelected: (selected, focused) {
              ref.read(selectedDayProvider.notifier).state = selected;
            },
            onPageChanged: (focused) {
              ref.read(focusedMonthProvider.notifier).state = DateTime(focused.year, focused.month);
            },
            calendarBuilders: CalendarBuilders(
              markerBuilder: (context, day, events) {
                final calendarDay = monthAsync.valueOrNull?.dayOf(day);
                if (calendarDay == null) return null;
                return Positioned(
                  bottom: 2,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (calendarDay.totalIncome > 0)
                        Container(width: 5, height: 5, margin: const EdgeInsets.symmetric(horizontal: 1), decoration: BoxDecoration(color: colorScheme.income, shape: BoxShape.circle)),
                      if (calendarDay.totalExpense > 0)
                        Container(width: 5, height: 5, margin: const EdgeInsets.symmetric(horizontal: 1), decoration: BoxDecoration(color: colorScheme.expense, shape: BoxShape.circle)),
                    ],
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),
          monthAsync.when(
            data: (month) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _MonthStat(label: l10n.calendarIncome, amount: month.totalIncome, color: colorScheme.income),
                  _MonthStat(label: l10n.calendarExpense, amount: month.totalExpense, color: colorScheme.expense),
                  _MonthStat(label: l10n.calendarNet, amount: month.netBalance, color: colorScheme.primary),
                ],
              ),
            ),
            loading: () => const SizedBox(height: 56, child: LoadingView()),
            error: (e, _) => Padding(padding: const EdgeInsets.all(12), child: Text(e.toString())),
          ),
          const Divider(height: 1),
          Expanded(
            child: monthAsync.when(
              data: (month) {
                final day = selectedDay == null ? null : month.dayOf(selectedDay);
                if (day == null || day.previewTransactions.isEmpty) {
                  return EmptyView(message: l10n.calendarNoTransactionsThisDay, icon: Icons.event_busy_outlined);
                }
                return ListView.builder(
                  itemCount: day.previewTransactions.length,
                  itemBuilder: (context, index) => TransactionTile(
                    transaction: day.previewTransactions[index],
                    showDate: false,
                  ),
                );
              },
              loading: () => const LoadingView(),
              error: (e, _) => ErrorView(message: e.toString()),
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthStat extends StatelessWidget {
  const _MonthStat({required this.label, required this.amount, required this.color});

  final String label;
  final double amount;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 2),
        Text(
          amount.toStringAsFixed(2),
          style: Theme.of(context).textTheme.titleSmall?.copyWith(color: color, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
