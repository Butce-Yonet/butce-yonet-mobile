// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Bütçe Yönet';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navTransactions => 'Transactions';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get navMore => 'More';

  @override
  String get commonSave => 'Save';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonAll => 'All';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonError => 'Something went wrong';

  @override
  String get commonUnexpectedError => 'An unexpected error occurred.';

  @override
  String get commonConnectionError =>
      'Could not reach the server. Check your internet connection.';

  @override
  String get commonOptional => 'optional';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonClear => 'Clear';

  @override
  String get commonApply => 'Apply';

  @override
  String get commonIncome => 'Income';

  @override
  String get commonExpense => 'Expense';

  @override
  String get commonSaving => 'Saving';

  @override
  String get welcomeTagline =>
      'Track your income and expenses,\nreach your goals with ease.';

  @override
  String get welcomeFeatureTransactions =>
      'Manage your income and expenses in one place';

  @override
  String get welcomeFeatureGoals => 'Set savings goals and track your progress';

  @override
  String get welcomeFeatureReports => 'Analyze your spending with reports';

  @override
  String get welcomeLoginButton => 'Log In with Email';

  @override
  String get welcomeFootnote =>
      'By continuing you\'ll log in with your Bütçe Yönet account.';

  @override
  String get loginTitle => 'Log In';

  @override
  String get loginRedirectError =>
      'An unexpected error occurred while logging in.';

  @override
  String dashboardGreeting(Object name) {
    return 'Hi, $name';
  }

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get dashboardNetBalanceThisMonth => 'Net balance this month';

  @override
  String get dashboardIncome => 'Income';

  @override
  String get dashboardExpense => 'Expense';

  @override
  String dashboardChangeVsLastMonth(Object percent) {
    return '$percent vs last month';
  }

  @override
  String get dashboardCategorySpending => 'Spending by Category';

  @override
  String get dashboardNoExpenseThisMonth => 'No expenses recorded this month.';

  @override
  String get dashboardRecentTransactions => 'Recent Transactions';

  @override
  String get dashboardViewAll => 'View all';

  @override
  String get dashboardNoTransactions => 'No transactions yet.';

  @override
  String get transactionsTitle => 'Transactions';

  @override
  String get transactionsEmpty => 'You haven\'t added any transactions yet.';

  @override
  String get transactionsEmptyFiltered => 'No transactions match this filter.';

  @override
  String get transactionsDeleteTitle => 'Delete transaction';

  @override
  String get transactionsDeleteConfirm =>
      'Are you sure you want to delete this transaction?';

  @override
  String get transactionsFilterTitle => 'Filter';

  @override
  String get transactionsFilterName => 'Transaction name';

  @override
  String get transactionsFilterStart => 'Start';

  @override
  String get transactionsFilterEnd => 'End';

  @override
  String get transactionFormNewTitle => 'New Transaction';

  @override
  String get transactionFormEditTitle => 'Edit Transaction';

  @override
  String get transactionFormExpense => 'Expense';

  @override
  String get transactionFormIncome => 'Income';

  @override
  String get transactionFormNameLabel => 'Title';

  @override
  String get transactionFormNameRequired => 'Enter a title';

  @override
  String get transactionFormAmountLabel => 'Amount';

  @override
  String get transactionFormAmountInvalid => 'Enter a valid amount';

  @override
  String get transactionFormCurrencyLabel => 'Currency';

  @override
  String get transactionFormDescriptionLabel => 'Description (optional)';

  @override
  String get transactionFormLabelsTitle => 'Labels';

  @override
  String get transactionFormNoLabels => 'No labels yet.';

  @override
  String get transactionFormSelectCurrency => 'Select a currency';

  @override
  String get transactionFormSave => 'Save';

  @override
  String get transactionFormAdd => 'Add';

  @override
  String get transactionFormDeleteTitle => 'Delete transaction';

  @override
  String get transactionFormDeleteConfirm =>
      'Are you sure you want to delete this transaction?';

  @override
  String get calendarTitle => 'Calendar';

  @override
  String get calendarIncome => 'Income';

  @override
  String get calendarExpense => 'Expense';

  @override
  String get calendarNet => 'Net';

  @override
  String get calendarNoTransactionsThisDay => 'No transactions on this day.';

  @override
  String get moreTitle => 'More';

  @override
  String get moreGoals => 'Goals';

  @override
  String get moreSubscriptions => 'Subscriptions';

  @override
  String get moreRecurring => 'Recurring Transactions';

  @override
  String get moreReports => 'Reports';

  @override
  String get moreLabels => 'Labels';

  @override
  String get moreSettings => 'Settings';

  @override
  String get labelsTitle => 'Labels';

  @override
  String get labelsEmpty => 'You haven\'t added any labels yet.';

  @override
  String get labelsDeleteTitle => 'Delete label';

  @override
  String labelsDeleteConfirm(Object name) {
    return 'Do you want to delete \"$name\"?';
  }

  @override
  String get labelsFormNewTitle => 'New Label';

  @override
  String get labelsFormEditTitle => 'Edit Label';

  @override
  String get labelsFormNameLabel => 'Label name';

  @override
  String get goalsTitle => 'Goals';

  @override
  String get goalsActive => 'Active';

  @override
  String get goalsCompleted => 'Completed';

  @override
  String get goalsSaved => 'Saved';

  @override
  String get goalsEmpty => 'No goals in this category.';

  @override
  String goalsDeadline(Object date) {
    return 'Target date: $date';
  }

  @override
  String get goalsContribute => 'Add Contribution';

  @override
  String get goalsDeleteTitle => 'Delete goal';

  @override
  String goalsDeleteConfirm(Object name) {
    return 'Do you want to delete \"$name\"?';
  }

  @override
  String get goalsContributeTitle => 'Add Contribution';

  @override
  String get goalsContributeAmount => 'Amount';

  @override
  String get goalsFormNewTitle => 'New Goal';

  @override
  String get goalsFormEditTitle => 'Edit Goal';

  @override
  String get goalsFormNameLabel => 'Goal name';

  @override
  String get goalsFormNameRequired => 'Enter a goal name';

  @override
  String get goalsFormTargetLabel => 'Target amount';

  @override
  String get goalsFormTargetInvalid => 'Enter a valid amount';

  @override
  String get goalsFormDeadlineLabel => 'Target date (optional)';

  @override
  String get subscriptionsTitle => 'Subscriptions';

  @override
  String get subscriptionsAll => 'All';

  @override
  String get subscriptionsEmpty => 'No subscriptions match this filter.';

  @override
  String subscriptionsNextOccurrence(Object date) {
    return 'Next: $date';
  }

  @override
  String get subscriptionsMarkPaid => 'Mark as paid';

  @override
  String get subscriptionsDeleteTitle => 'Delete subscription';

  @override
  String subscriptionsDeleteConfirm(Object name) {
    return 'Do you want to delete \"$name\"?';
  }

  @override
  String get subscriptionsPayTitle => 'Mark as Paid';

  @override
  String get subscriptionsPayAmount => 'Amount paid';

  @override
  String get subscriptionsFormNewTitle => 'New Subscription';

  @override
  String get subscriptionsFormEditTitle => 'Edit Subscription';

  @override
  String get subscriptionsFormNameLabel => 'Subscription name';

  @override
  String get subscriptionsFormNameRequired => 'Enter a name';

  @override
  String get subscriptionsFormAmountLabel => 'Amount (optional)';

  @override
  String get subscriptionsFormFrequencyLabel => 'Frequency';

  @override
  String subscriptionsFormStartDate(Object date) {
    return 'Start: $date';
  }

  @override
  String get statusUpcoming => 'Upcoming';

  @override
  String get statusPaid => 'Paid';

  @override
  String get statusOverdue => 'Overdue';

  @override
  String get recurringTitle => 'Recurring Transactions';

  @override
  String get recurringEmpty => 'No recurring transactions yet.';

  @override
  String recurringNextOccurrence(Object date) {
    return 'Next: $date';
  }

  @override
  String get recurringDeleteTitle => 'Delete';

  @override
  String recurringDeleteConfirm(Object name) {
    return 'Do you want to delete \"$name\"?';
  }

  @override
  String get recurringFormNewTitle => 'New Recurring Transaction';

  @override
  String get recurringFormEditTitle => 'Edit Recurring Transaction';

  @override
  String get recurringFormNameLabel => 'Name';

  @override
  String get recurringFormNameRequired => 'Enter a name';

  @override
  String get recurringFormDescriptionLabel => 'Description (optional)';

  @override
  String get recurringFormAmountLabel => 'Amount';

  @override
  String get recurringFormAmountRequired => 'Enter a valid amount';

  @override
  String get recurringFormSelectCurrency => 'Select a currency';

  @override
  String get recurringFormFrequencyLabel => 'Frequency';

  @override
  String recurringFormStartDate(Object date) {
    return 'Start: $date';
  }

  @override
  String get recurringFormEndDateOptional => 'End date (optional)';

  @override
  String recurringFormEndDate(Object date) {
    return 'End: $date';
  }

  @override
  String get frequencyDaily => 'Daily';

  @override
  String get frequencyWeekly => 'Weekly';

  @override
  String get frequencyMonthly => 'Monthly';

  @override
  String get frequencyYearly => 'Yearly';

  @override
  String get frequencyLastDayOfTheMonth => 'Last Day of the Month';

  @override
  String get frequencyFirstBusinessDayOfTheMonth =>
      'First Business Day of the Month';

  @override
  String get frequencyLastBusinessDayOfTheMonth =>
      'Last Business Day of the Month';

  @override
  String get frequencyXThOfTheMonth => 'Specific Day of the Month';

  @override
  String get frequencyIntervalDayOfMonth => 'Day of the month (1-31)';

  @override
  String get frequencyIntervalRepeatEvery => 'Repeat every';

  @override
  String get reportsTitle => 'Reports';

  @override
  String get reportsThisMonth => 'This Month';

  @override
  String get reportsLastMonth => 'Last Month';

  @override
  String get reportsLast30Days => 'Last 30 Days';

  @override
  String get reportsPeriodSummaryTitle => 'Period Summary';

  @override
  String get reportsIncome => 'Income';

  @override
  String get reportsExpense => 'Expense';

  @override
  String get reportsNet => 'Net';

  @override
  String get reportsCategorySpendingTitle => 'Spending Breakdown';

  @override
  String get reportsNoExpenseThisPeriod =>
      'No expenses recorded for this period.';

  @override
  String get reportsDetailedTitle => 'Detailed Report';

  @override
  String get reportsCategorizedTab => 'Categorized';

  @override
  String get reportsNonCategorizedTab => 'Uncategorized';

  @override
  String get reportsFilterType => 'Transaction Type';

  @override
  String get reportsFilterLabel => 'Category';

  @override
  String get reportsNoLabel => 'No label';

  @override
  String get reportsNoData => 'No data found for the selected filters.';

  @override
  String get reportsColumnTerm => 'Period';

  @override
  String get reportsColumnLabel => 'Category';

  @override
  String get reportsColumnType => 'Type';

  @override
  String get reportsColumnCurrency => 'Currency';

  @override
  String get reportsColumnAmount => 'Amount';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsPlansTitle => 'Plans';

  @override
  String get settingsFree => 'Free';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageTurkish => 'Türkçe';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLogout => 'Log Out';

  @override
  String get planFreeTitle => 'Free Plan';

  @override
  String get planFreeDescription => 'Limited usage with basic features';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';
}
