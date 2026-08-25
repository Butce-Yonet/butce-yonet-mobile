import '../models/recurring_interval.dart';
import '../models/subscription_status.dart';
import '../models/transaction_type.dart';
import '../../l10n/app_localizations.dart';

extension TransactionTypeLabel on TransactionType {
  String label(AppLocalizations l10n) => switch (this) {
        TransactionType.income => l10n.commonIncome,
        TransactionType.expense => l10n.commonExpense,
        TransactionType.saving => l10n.commonSaving,
      };
}

extension RecurringIntervalLabel on RecurringInterval {
  String label(AppLocalizations l10n) => switch (this) {
        RecurringInterval.daily => l10n.frequencyDaily,
        RecurringInterval.weekly => l10n.frequencyWeekly,
        RecurringInterval.monthly => l10n.frequencyMonthly,
        RecurringInterval.yearly => l10n.frequencyYearly,
        RecurringInterval.lastDayOfTheMonth => l10n.frequencyLastDayOfTheMonth,
        RecurringInterval.firstBusinessDayOfTheMonth => l10n.frequencyFirstBusinessDayOfTheMonth,
        RecurringInterval.lastBusinessDayOfTheMonth => l10n.frequencyLastBusinessDayOfTheMonth,
        RecurringInterval.xThOfTheMonth => l10n.frequencyXThOfTheMonth,
      };

  String intervalNumberLabel(AppLocalizations l10n) =>
      this == RecurringInterval.xThOfTheMonth ? l10n.frequencyIntervalDayOfMonth : l10n.frequencyIntervalRepeatEvery;
}

extension SubscriptionStatusLabel on SubscriptionStatus {
  String label(AppLocalizations l10n) => switch (this) {
        SubscriptionStatus.upcoming => l10n.statusUpcoming,
        SubscriptionStatus.paid => l10n.statusPaid,
        SubscriptionStatus.overdue => l10n.statusOverdue,
      };
}
