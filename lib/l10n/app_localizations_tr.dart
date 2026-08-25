// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Bütçe Yönet';

  @override
  String get navDashboard => 'Panel';

  @override
  String get navTransactions => 'İşlemler';

  @override
  String get navCalendar => 'Takvim';

  @override
  String get navMore => 'Diğer';

  @override
  String get commonSave => 'Kaydet';

  @override
  String get commonCancel => 'Vazgeç';

  @override
  String get commonDelete => 'Sil';

  @override
  String get commonEdit => 'Düzenle';

  @override
  String get commonAdd => 'Ekle';

  @override
  String get commonAll => 'Tümü';

  @override
  String get commonRetry => 'Tekrar dene';

  @override
  String get commonError => 'Bir hata oluştu';

  @override
  String get commonUnexpectedError => 'Beklenmeyen bir hata oluştu.';

  @override
  String get commonConnectionError =>
      'Sunucuya ulaşılamadı. İnternet bağlantınızı kontrol edin.';

  @override
  String get commonOptional => 'opsiyonel';

  @override
  String get commonConfirm => 'Onayla';

  @override
  String get commonClear => 'Temizle';

  @override
  String get commonApply => 'Uygula';

  @override
  String get commonIncome => 'Gelir';

  @override
  String get commonExpense => 'Gider';

  @override
  String get commonSaving => 'Birikim';

  @override
  String get welcomeTagline =>
      'Gelir ve giderlerini takip et,\nhedeflerine kolayca ulaş.';

  @override
  String get welcomeFeatureTransactions =>
      'Gelir ve giderlerini tek yerden yönet';

  @override
  String get welcomeFeatureGoals =>
      'Birikim hedefleri belirle, ilerlemeni izle';

  @override
  String get welcomeFeatureReports => 'Harcamalarını raporlarla analiz et';

  @override
  String get welcomeLoginButton => 'E-posta ile Giriş Yap';

  @override
  String get welcomeFootnote =>
      'Devam ederek Bütçe Yönet hesabınla giriş yaparsın.';

  @override
  String get loginTitle => 'Giriş Yap';

  @override
  String get loginRedirectError =>
      'Giriş sırasında beklenmeyen bir hata oluştu.';

  @override
  String dashboardGreeting(Object name) {
    return 'Merhaba, $name';
  }

  @override
  String get dashboardTitle => 'Panel';

  @override
  String get dashboardNetBalanceThisMonth => 'Bu ay net bakiye';

  @override
  String get dashboardIncome => 'Gelir';

  @override
  String get dashboardExpense => 'Gider';

  @override
  String dashboardChangeVsLastMonth(Object percent) {
    return '$percent geçen aya göre';
  }

  @override
  String get dashboardCategorySpending => 'Kategori Bazlı Harcama';

  @override
  String get dashboardNoExpenseThisMonth => 'Bu ay için harcama kaydı yok.';

  @override
  String get dashboardRecentTransactions => 'Son İşlemler';

  @override
  String get dashboardViewAll => 'Tümünü gör';

  @override
  String get dashboardNoTransactions => 'Henüz işlem yok.';

  @override
  String get transactionsTitle => 'İşlemler';

  @override
  String get transactionsEmpty => 'Henüz işlem eklemediniz.';

  @override
  String get transactionsEmptyFiltered => 'Filtreyle eşleşen işlem yok.';

  @override
  String get transactionsDeleteTitle => 'İşlemi sil';

  @override
  String get transactionsDeleteConfirm =>
      'Bu işlemi silmek istediğinize emin misiniz?';

  @override
  String get transactionsFilterTitle => 'Filtrele';

  @override
  String get transactionsFilterName => 'İşlem adı';

  @override
  String get transactionsFilterStart => 'Başlangıç';

  @override
  String get transactionsFilterEnd => 'Bitiş';

  @override
  String get transactionFormNewTitle => 'Yeni İşlem';

  @override
  String get transactionFormEditTitle => 'İşlemi Düzenle';

  @override
  String get transactionFormExpense => 'Gider';

  @override
  String get transactionFormIncome => 'Gelir';

  @override
  String get transactionFormNameLabel => 'Başlık';

  @override
  String get transactionFormNameRequired => 'Başlık girin';

  @override
  String get transactionFormAmountLabel => 'Tutar';

  @override
  String get transactionFormAmountInvalid => 'Geçerli bir tutar girin';

  @override
  String get transactionFormCurrencyLabel => 'Birim';

  @override
  String get transactionFormDescriptionLabel => 'Açıklama (opsiyonel)';

  @override
  String get transactionFormLabelsTitle => 'Etiketler';

  @override
  String get transactionFormNoLabels => 'Henüz etiket yok.';

  @override
  String get transactionFormSelectCurrency => 'Para birimi seçin';

  @override
  String get transactionFormSave => 'Kaydet';

  @override
  String get transactionFormAdd => 'Ekle';

  @override
  String get transactionFormDeleteTitle => 'İşlemi sil';

  @override
  String get transactionFormDeleteConfirm =>
      'Bu işlemi silmek istediğinize emin misiniz?';

  @override
  String get calendarTitle => 'Takvim';

  @override
  String get calendarIncome => 'Gelir';

  @override
  String get calendarExpense => 'Gider';

  @override
  String get calendarNet => 'Net';

  @override
  String get calendarNoTransactionsThisDay => 'Bu günde işlem yok.';

  @override
  String get moreTitle => 'Diğer';

  @override
  String get moreGoals => 'Hedefler';

  @override
  String get moreSubscriptions => 'Abonelikler';

  @override
  String get moreRecurring => 'Tekrarlayan İşlemler';

  @override
  String get moreReports => 'Raporlar';

  @override
  String get moreLabels => 'Etiketler';

  @override
  String get moreSettings => 'Ayarlar';

  @override
  String get labelsTitle => 'Etiketler';

  @override
  String get labelsEmpty => 'Henüz etiket eklemediniz.';

  @override
  String get labelsDeleteTitle => 'Etiketi sil';

  @override
  String labelsDeleteConfirm(Object name) {
    return '\"$name\" etiketini silmek istiyor musunuz?';
  }

  @override
  String get labelsFormNewTitle => 'Yeni Etiket';

  @override
  String get labelsFormEditTitle => 'Etiketi Düzenle';

  @override
  String get labelsFormNameLabel => 'Etiket adı';

  @override
  String get goalsTitle => 'Hedefler';

  @override
  String get goalsActive => 'Aktif';

  @override
  String get goalsCompleted => 'Tamamlanan';

  @override
  String get goalsSaved => 'Biriken';

  @override
  String get goalsEmpty => 'Bu kategoride hedef yok.';

  @override
  String goalsDeadline(Object date) {
    return 'Hedef tarih: $date';
  }

  @override
  String get goalsContribute => 'Katkı Ekle';

  @override
  String get goalsDeleteTitle => 'Hedefi sil';

  @override
  String goalsDeleteConfirm(Object name) {
    return '\"$name\" hedefini silmek istiyor musunuz?';
  }

  @override
  String get goalsContributeTitle => 'Katkı Ekle';

  @override
  String get goalsContributeAmount => 'Tutar';

  @override
  String get goalsFormNewTitle => 'Yeni Hedef';

  @override
  String get goalsFormEditTitle => 'Hedefi Düzenle';

  @override
  String get goalsFormNameLabel => 'Hedef adı';

  @override
  String get goalsFormNameRequired => 'Hedef adı girin';

  @override
  String get goalsFormTargetLabel => 'Hedef tutar';

  @override
  String get goalsFormTargetInvalid => 'Geçerli tutar girin';

  @override
  String get goalsFormDeadlineLabel => 'Hedef tarih (opsiyonel)';

  @override
  String get subscriptionsTitle => 'Abonelikler';

  @override
  String get subscriptionsAll => 'Tümü';

  @override
  String get subscriptionsEmpty => 'Bu filtrede abonelik yok.';

  @override
  String subscriptionsNextOccurrence(Object date) {
    return 'Sıradaki: $date';
  }

  @override
  String get subscriptionsMarkPaid => 'Ödendi olarak işaretle';

  @override
  String get subscriptionsDeleteTitle => 'Aboneliği sil';

  @override
  String subscriptionsDeleteConfirm(Object name) {
    return '\"$name\" aboneliğini silmek istiyor musunuz?';
  }

  @override
  String get subscriptionsPayTitle => 'Ödendi Olarak İşaretle';

  @override
  String get subscriptionsPayAmount => 'Ödenen tutar';

  @override
  String get subscriptionsFormNewTitle => 'Yeni Abonelik';

  @override
  String get subscriptionsFormEditTitle => 'Aboneliği Düzenle';

  @override
  String get subscriptionsFormNameLabel => 'Abonelik adı';

  @override
  String get subscriptionsFormNameRequired => 'Ad girin';

  @override
  String get subscriptionsFormAmountLabel => 'Tutar (opsiyonel)';

  @override
  String get subscriptionsFormFrequencyLabel => 'Sıklık';

  @override
  String subscriptionsFormStartDate(Object date) {
    return 'Başlangıç: $date';
  }

  @override
  String get statusUpcoming => 'Yaklaşan';

  @override
  String get statusPaid => 'Ödendi';

  @override
  String get statusOverdue => 'Gecikmiş';

  @override
  String get recurringTitle => 'Tekrarlayan İşlemler';

  @override
  String get recurringEmpty => 'Henüz tekrarlayan işlem yok.';

  @override
  String recurringNextOccurrence(Object date) {
    return 'Sıradaki: $date';
  }

  @override
  String get recurringDeleteTitle => 'Sil';

  @override
  String recurringDeleteConfirm(Object name) {
    return '\"$name\" tekrarlayan işlemini silmek istiyor musunuz?';
  }

  @override
  String get recurringFormNewTitle => 'Yeni Tekrarlayan İşlem';

  @override
  String get recurringFormEditTitle => 'Tekrarlayan İşlemi Düzenle';

  @override
  String get recurringFormNameLabel => 'Ad';

  @override
  String get recurringFormNameRequired => 'Ad girin';

  @override
  String get recurringFormDescriptionLabel => 'Açıklama (opsiyonel)';

  @override
  String get recurringFormAmountLabel => 'Tutar';

  @override
  String get recurringFormAmountRequired => 'Geçerli tutar girin';

  @override
  String get recurringFormSelectCurrency => 'Para birimi seçin';

  @override
  String get recurringFormFrequencyLabel => 'Sıklık';

  @override
  String recurringFormStartDate(Object date) {
    return 'Başlangıç: $date';
  }

  @override
  String get recurringFormEndDateOptional => 'Bitiş tarihi (opsiyonel)';

  @override
  String recurringFormEndDate(Object date) {
    return 'Bitiş: $date';
  }

  @override
  String get frequencyDaily => 'Günlük';

  @override
  String get frequencyWeekly => 'Haftalık';

  @override
  String get frequencyMonthly => 'Aylık';

  @override
  String get frequencyYearly => 'Yıllık';

  @override
  String get frequencyLastDayOfTheMonth => 'Ayın Son Günü';

  @override
  String get frequencyFirstBusinessDayOfTheMonth => 'Ayın İlk İş Günü';

  @override
  String get frequencyLastBusinessDayOfTheMonth => 'Ayın Son İş Günü';

  @override
  String get frequencyXThOfTheMonth => 'Ayın Belirli Günü';

  @override
  String get frequencyIntervalDayOfMonth => 'Ayın kaçında (1-31)';

  @override
  String get frequencyIntervalRepeatEvery => 'Kaç birimde bir tekrarlasın';

  @override
  String get reportsTitle => 'Raporlar';

  @override
  String get reportsThisMonth => 'Bu Ay';

  @override
  String get reportsLastMonth => 'Geçen Ay';

  @override
  String get reportsLast30Days => 'Son 30 Gün';

  @override
  String get reportsPeriodSummaryTitle => 'Dönem Özeti';

  @override
  String get reportsIncome => 'Gelir';

  @override
  String get reportsExpense => 'Gider';

  @override
  String get reportsNet => 'Net';

  @override
  String get reportsCategorySpendingTitle => 'Harcama Dağılımı';

  @override
  String get reportsNoExpenseThisPeriod => 'Bu dönem için harcama kaydı yok.';

  @override
  String get reportsDetailedTitle => 'Detaylı Rapor';

  @override
  String get reportsCategorizedTab => 'Kategorize';

  @override
  String get reportsNonCategorizedTab => 'Kategorize Edilmemiş';

  @override
  String get reportsFilterType => 'İşlem Türü';

  @override
  String get reportsFilterLabel => 'Kategori';

  @override
  String get reportsNoLabel => 'Etiketsiz';

  @override
  String get reportsNoData => 'Seçili filtreler için veri bulunamadı.';

  @override
  String get reportsColumnTerm => 'Dönem';

  @override
  String get reportsColumnLabel => 'Kategori';

  @override
  String get reportsColumnType => 'Tür';

  @override
  String get reportsColumnCurrency => 'Para Birimi';

  @override
  String get reportsColumnAmount => 'Tutar';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsPlansTitle => 'Paketler';

  @override
  String get settingsFree => 'Ücretsiz';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsLanguageTurkish => 'Türkçe';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLogout => 'Çıkış Yap';

  @override
  String get planFreeTitle => 'Ücretsiz Plan';

  @override
  String get planFreeDescription => 'Temel özelliklerle sınırlı kullanım';

  @override
  String get emailLabel => 'E-posta';

  @override
  String get passwordLabel => 'Şifre';
}
