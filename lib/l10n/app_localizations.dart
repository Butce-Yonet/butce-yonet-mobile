import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('tr'),
  ];

  /// No description provided for @appName.
  ///
  /// In tr, this message translates to:
  /// **'Bütçe Yönet'**
  String get appName;

  /// No description provided for @navDashboard.
  ///
  /// In tr, this message translates to:
  /// **'Panel'**
  String get navDashboard;

  /// No description provided for @navTransactions.
  ///
  /// In tr, this message translates to:
  /// **'İşlemler'**
  String get navTransactions;

  /// No description provided for @navCalendar.
  ///
  /// In tr, this message translates to:
  /// **'Takvim'**
  String get navCalendar;

  /// No description provided for @navMore.
  ///
  /// In tr, this message translates to:
  /// **'Diğer'**
  String get navMore;

  /// No description provided for @commonSave.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get commonSave;

  /// No description provided for @commonCancel.
  ///
  /// In tr, this message translates to:
  /// **'Vazgeç'**
  String get commonCancel;

  /// No description provided for @commonDelete.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get commonDelete;

  /// No description provided for @commonEdit.
  ///
  /// In tr, this message translates to:
  /// **'Düzenle'**
  String get commonEdit;

  /// No description provided for @commonAdd.
  ///
  /// In tr, this message translates to:
  /// **'Ekle'**
  String get commonAdd;

  /// No description provided for @commonAll.
  ///
  /// In tr, this message translates to:
  /// **'Tümü'**
  String get commonAll;

  /// No description provided for @commonRetry.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar dene'**
  String get commonRetry;

  /// No description provided for @commonError.
  ///
  /// In tr, this message translates to:
  /// **'Bir hata oluştu'**
  String get commonError;

  /// No description provided for @commonUnexpectedError.
  ///
  /// In tr, this message translates to:
  /// **'Beklenmeyen bir hata oluştu.'**
  String get commonUnexpectedError;

  /// No description provided for @commonConnectionError.
  ///
  /// In tr, this message translates to:
  /// **'Sunucuya ulaşılamadı. İnternet bağlantınızı kontrol edin.'**
  String get commonConnectionError;

  /// No description provided for @commonOptional.
  ///
  /// In tr, this message translates to:
  /// **'opsiyonel'**
  String get commonOptional;

  /// No description provided for @commonConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Onayla'**
  String get commonConfirm;

  /// No description provided for @commonClear.
  ///
  /// In tr, this message translates to:
  /// **'Temizle'**
  String get commonClear;

  /// No description provided for @commonApply.
  ///
  /// In tr, this message translates to:
  /// **'Uygula'**
  String get commonApply;

  /// No description provided for @commonIncome.
  ///
  /// In tr, this message translates to:
  /// **'Gelir'**
  String get commonIncome;

  /// No description provided for @commonExpense.
  ///
  /// In tr, this message translates to:
  /// **'Gider'**
  String get commonExpense;

  /// No description provided for @commonSaving.
  ///
  /// In tr, this message translates to:
  /// **'Birikim'**
  String get commonSaving;

  /// No description provided for @welcomeTagline.
  ///
  /// In tr, this message translates to:
  /// **'Gelir ve giderlerini takip et,\nhedeflerine kolayca ulaş.'**
  String get welcomeTagline;

  /// No description provided for @welcomeFeatureTransactions.
  ///
  /// In tr, this message translates to:
  /// **'Gelir ve giderlerini tek yerden yönet'**
  String get welcomeFeatureTransactions;

  /// No description provided for @welcomeFeatureGoals.
  ///
  /// In tr, this message translates to:
  /// **'Birikim hedefleri belirle, ilerlemeni izle'**
  String get welcomeFeatureGoals;

  /// No description provided for @welcomeFeatureReports.
  ///
  /// In tr, this message translates to:
  /// **'Harcamalarını raporlarla analiz et'**
  String get welcomeFeatureReports;

  /// No description provided for @welcomeLoginButton.
  ///
  /// In tr, this message translates to:
  /// **'E-posta ile Giriş Yap'**
  String get welcomeLoginButton;

  /// No description provided for @welcomeFootnote.
  ///
  /// In tr, this message translates to:
  /// **'Devam ederek Bütçe Yönet hesabınla giriş yaparsın.'**
  String get welcomeFootnote;

  /// No description provided for @loginTitle.
  ///
  /// In tr, this message translates to:
  /// **'Giriş Yap'**
  String get loginTitle;

  /// No description provided for @loginRedirectError.
  ///
  /// In tr, this message translates to:
  /// **'Giriş sırasında beklenmeyen bir hata oluştu.'**
  String get loginRedirectError;

  /// No description provided for @dashboardGreeting.
  ///
  /// In tr, this message translates to:
  /// **'Merhaba, {name}'**
  String dashboardGreeting(Object name);

  /// No description provided for @dashboardTitle.
  ///
  /// In tr, this message translates to:
  /// **'Panel'**
  String get dashboardTitle;

  /// No description provided for @dashboardNetBalanceThisMonth.
  ///
  /// In tr, this message translates to:
  /// **'Bu ay net bakiye'**
  String get dashboardNetBalanceThisMonth;

  /// No description provided for @dashboardIncome.
  ///
  /// In tr, this message translates to:
  /// **'Gelir'**
  String get dashboardIncome;

  /// No description provided for @dashboardExpense.
  ///
  /// In tr, this message translates to:
  /// **'Gider'**
  String get dashboardExpense;

  /// No description provided for @dashboardChangeVsLastMonth.
  ///
  /// In tr, this message translates to:
  /// **'{percent} geçen aya göre'**
  String dashboardChangeVsLastMonth(Object percent);

  /// No description provided for @dashboardCategorySpending.
  ///
  /// In tr, this message translates to:
  /// **'Kategori Bazlı Harcama'**
  String get dashboardCategorySpending;

  /// No description provided for @dashboardNoExpenseThisMonth.
  ///
  /// In tr, this message translates to:
  /// **'Bu ay için harcama kaydı yok.'**
  String get dashboardNoExpenseThisMonth;

  /// No description provided for @dashboardRecentTransactions.
  ///
  /// In tr, this message translates to:
  /// **'Son İşlemler'**
  String get dashboardRecentTransactions;

  /// No description provided for @dashboardViewAll.
  ///
  /// In tr, this message translates to:
  /// **'Tümünü gör'**
  String get dashboardViewAll;

  /// No description provided for @dashboardNoTransactions.
  ///
  /// In tr, this message translates to:
  /// **'Henüz işlem yok.'**
  String get dashboardNoTransactions;

  /// No description provided for @transactionsTitle.
  ///
  /// In tr, this message translates to:
  /// **'İşlemler'**
  String get transactionsTitle;

  /// No description provided for @transactionsEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Henüz işlem eklemediniz.'**
  String get transactionsEmpty;

  /// No description provided for @transactionsEmptyFiltered.
  ///
  /// In tr, this message translates to:
  /// **'Filtreyle eşleşen işlem yok.'**
  String get transactionsEmptyFiltered;

  /// No description provided for @transactionsDeleteTitle.
  ///
  /// In tr, this message translates to:
  /// **'İşlemi sil'**
  String get transactionsDeleteTitle;

  /// No description provided for @transactionsDeleteConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Bu işlemi silmek istediğinize emin misiniz?'**
  String get transactionsDeleteConfirm;

  /// No description provided for @transactionsFilterTitle.
  ///
  /// In tr, this message translates to:
  /// **'Filtrele'**
  String get transactionsFilterTitle;

  /// No description provided for @transactionsFilterName.
  ///
  /// In tr, this message translates to:
  /// **'İşlem adı'**
  String get transactionsFilterName;

  /// No description provided for @transactionsFilterStart.
  ///
  /// In tr, this message translates to:
  /// **'Başlangıç'**
  String get transactionsFilterStart;

  /// No description provided for @transactionsFilterEnd.
  ///
  /// In tr, this message translates to:
  /// **'Bitiş'**
  String get transactionsFilterEnd;

  /// No description provided for @transactionFormNewTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni İşlem'**
  String get transactionFormNewTitle;

  /// No description provided for @transactionFormEditTitle.
  ///
  /// In tr, this message translates to:
  /// **'İşlemi Düzenle'**
  String get transactionFormEditTitle;

  /// No description provided for @transactionFormExpense.
  ///
  /// In tr, this message translates to:
  /// **'Gider'**
  String get transactionFormExpense;

  /// No description provided for @transactionFormIncome.
  ///
  /// In tr, this message translates to:
  /// **'Gelir'**
  String get transactionFormIncome;

  /// No description provided for @transactionFormNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Başlık'**
  String get transactionFormNameLabel;

  /// No description provided for @transactionFormNameRequired.
  ///
  /// In tr, this message translates to:
  /// **'Başlık girin'**
  String get transactionFormNameRequired;

  /// No description provided for @transactionFormAmountLabel.
  ///
  /// In tr, this message translates to:
  /// **'Tutar'**
  String get transactionFormAmountLabel;

  /// No description provided for @transactionFormAmountInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Geçerli bir tutar girin'**
  String get transactionFormAmountInvalid;

  /// No description provided for @transactionFormCurrencyLabel.
  ///
  /// In tr, this message translates to:
  /// **'Birim'**
  String get transactionFormCurrencyLabel;

  /// No description provided for @transactionFormDescriptionLabel.
  ///
  /// In tr, this message translates to:
  /// **'Açıklama (opsiyonel)'**
  String get transactionFormDescriptionLabel;

  /// No description provided for @transactionFormLabelsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Etiketler'**
  String get transactionFormLabelsTitle;

  /// No description provided for @transactionFormNoLabels.
  ///
  /// In tr, this message translates to:
  /// **'Henüz etiket yok.'**
  String get transactionFormNoLabels;

  /// No description provided for @transactionFormSelectCurrency.
  ///
  /// In tr, this message translates to:
  /// **'Para birimi seçin'**
  String get transactionFormSelectCurrency;

  /// No description provided for @transactionFormSave.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get transactionFormSave;

  /// No description provided for @transactionFormAdd.
  ///
  /// In tr, this message translates to:
  /// **'Ekle'**
  String get transactionFormAdd;

  /// No description provided for @transactionFormDeleteTitle.
  ///
  /// In tr, this message translates to:
  /// **'İşlemi sil'**
  String get transactionFormDeleteTitle;

  /// No description provided for @transactionFormDeleteConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Bu işlemi silmek istediğinize emin misiniz?'**
  String get transactionFormDeleteConfirm;

  /// No description provided for @calendarTitle.
  ///
  /// In tr, this message translates to:
  /// **'Takvim'**
  String get calendarTitle;

  /// No description provided for @calendarIncome.
  ///
  /// In tr, this message translates to:
  /// **'Gelir'**
  String get calendarIncome;

  /// No description provided for @calendarExpense.
  ///
  /// In tr, this message translates to:
  /// **'Gider'**
  String get calendarExpense;

  /// No description provided for @calendarNet.
  ///
  /// In tr, this message translates to:
  /// **'Net'**
  String get calendarNet;

  /// No description provided for @calendarNoTransactionsThisDay.
  ///
  /// In tr, this message translates to:
  /// **'Bu günde işlem yok.'**
  String get calendarNoTransactionsThisDay;

  /// No description provided for @moreTitle.
  ///
  /// In tr, this message translates to:
  /// **'Diğer'**
  String get moreTitle;

  /// No description provided for @moreGoals.
  ///
  /// In tr, this message translates to:
  /// **'Hedefler'**
  String get moreGoals;

  /// No description provided for @moreSubscriptions.
  ///
  /// In tr, this message translates to:
  /// **'Abonelikler'**
  String get moreSubscriptions;

  /// No description provided for @moreRecurring.
  ///
  /// In tr, this message translates to:
  /// **'Tekrarlayan İşlemler'**
  String get moreRecurring;

  /// No description provided for @moreReports.
  ///
  /// In tr, this message translates to:
  /// **'Raporlar'**
  String get moreReports;

  /// No description provided for @moreLabels.
  ///
  /// In tr, this message translates to:
  /// **'Etiketler'**
  String get moreLabels;

  /// No description provided for @moreSettings.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get moreSettings;

  /// No description provided for @labelsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Etiketler'**
  String get labelsTitle;

  /// No description provided for @labelsEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Henüz etiket eklemediniz.'**
  String get labelsEmpty;

  /// No description provided for @labelsDeleteTitle.
  ///
  /// In tr, this message translates to:
  /// **'Etiketi sil'**
  String get labelsDeleteTitle;

  /// No description provided for @labelsDeleteConfirm.
  ///
  /// In tr, this message translates to:
  /// **'\"{name}\" etiketini silmek istiyor musunuz?'**
  String labelsDeleteConfirm(Object name);

  /// No description provided for @labelsFormNewTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Etiket'**
  String get labelsFormNewTitle;

  /// No description provided for @labelsFormEditTitle.
  ///
  /// In tr, this message translates to:
  /// **'Etiketi Düzenle'**
  String get labelsFormEditTitle;

  /// No description provided for @labelsFormNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Etiket adı'**
  String get labelsFormNameLabel;

  /// No description provided for @goalsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hedefler'**
  String get goalsTitle;

  /// No description provided for @goalsActive.
  ///
  /// In tr, this message translates to:
  /// **'Aktif'**
  String get goalsActive;

  /// No description provided for @goalsCompleted.
  ///
  /// In tr, this message translates to:
  /// **'Tamamlanan'**
  String get goalsCompleted;

  /// No description provided for @goalsSaved.
  ///
  /// In tr, this message translates to:
  /// **'Biriken'**
  String get goalsSaved;

  /// No description provided for @goalsEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Bu kategoride hedef yok.'**
  String get goalsEmpty;

  /// No description provided for @goalsDeadline.
  ///
  /// In tr, this message translates to:
  /// **'Hedef tarih: {date}'**
  String goalsDeadline(Object date);

  /// No description provided for @goalsContribute.
  ///
  /// In tr, this message translates to:
  /// **'Katkı Ekle'**
  String get goalsContribute;

  /// No description provided for @goalsDeleteTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hedefi sil'**
  String get goalsDeleteTitle;

  /// No description provided for @goalsDeleteConfirm.
  ///
  /// In tr, this message translates to:
  /// **'\"{name}\" hedefini silmek istiyor musunuz?'**
  String goalsDeleteConfirm(Object name);

  /// No description provided for @goalsContributeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Katkı Ekle'**
  String get goalsContributeTitle;

  /// No description provided for @goalsContributeAmount.
  ///
  /// In tr, this message translates to:
  /// **'Tutar'**
  String get goalsContributeAmount;

  /// No description provided for @goalsFormNewTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Hedef'**
  String get goalsFormNewTitle;

  /// No description provided for @goalsFormEditTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hedefi Düzenle'**
  String get goalsFormEditTitle;

  /// No description provided for @goalsFormNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Hedef adı'**
  String get goalsFormNameLabel;

  /// No description provided for @goalsFormNameRequired.
  ///
  /// In tr, this message translates to:
  /// **'Hedef adı girin'**
  String get goalsFormNameRequired;

  /// No description provided for @goalsFormTargetLabel.
  ///
  /// In tr, this message translates to:
  /// **'Hedef tutar'**
  String get goalsFormTargetLabel;

  /// No description provided for @goalsFormTargetInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Geçerli tutar girin'**
  String get goalsFormTargetInvalid;

  /// No description provided for @goalsFormDeadlineLabel.
  ///
  /// In tr, this message translates to:
  /// **'Hedef tarih (opsiyonel)'**
  String get goalsFormDeadlineLabel;

  /// No description provided for @subscriptionsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Abonelikler'**
  String get subscriptionsTitle;

  /// No description provided for @subscriptionsAll.
  ///
  /// In tr, this message translates to:
  /// **'Tümü'**
  String get subscriptionsAll;

  /// No description provided for @subscriptionsEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Bu filtrede abonelik yok.'**
  String get subscriptionsEmpty;

  /// No description provided for @subscriptionsNextOccurrence.
  ///
  /// In tr, this message translates to:
  /// **'Sıradaki: {date}'**
  String subscriptionsNextOccurrence(Object date);

  /// No description provided for @subscriptionsMarkPaid.
  ///
  /// In tr, this message translates to:
  /// **'Ödendi olarak işaretle'**
  String get subscriptionsMarkPaid;

  /// No description provided for @subscriptionsDeleteTitle.
  ///
  /// In tr, this message translates to:
  /// **'Aboneliği sil'**
  String get subscriptionsDeleteTitle;

  /// No description provided for @subscriptionsDeleteConfirm.
  ///
  /// In tr, this message translates to:
  /// **'\"{name}\" aboneliğini silmek istiyor musunuz?'**
  String subscriptionsDeleteConfirm(Object name);

  /// No description provided for @subscriptionsPayTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ödendi Olarak İşaretle'**
  String get subscriptionsPayTitle;

  /// No description provided for @subscriptionsPayAmount.
  ///
  /// In tr, this message translates to:
  /// **'Ödenen tutar'**
  String get subscriptionsPayAmount;

  /// No description provided for @subscriptionsFormNewTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Abonelik'**
  String get subscriptionsFormNewTitle;

  /// No description provided for @subscriptionsFormEditTitle.
  ///
  /// In tr, this message translates to:
  /// **'Aboneliği Düzenle'**
  String get subscriptionsFormEditTitle;

  /// No description provided for @subscriptionsFormNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Abonelik adı'**
  String get subscriptionsFormNameLabel;

  /// No description provided for @subscriptionsFormNameRequired.
  ///
  /// In tr, this message translates to:
  /// **'Ad girin'**
  String get subscriptionsFormNameRequired;

  /// No description provided for @subscriptionsFormAmountLabel.
  ///
  /// In tr, this message translates to:
  /// **'Tutar (opsiyonel)'**
  String get subscriptionsFormAmountLabel;

  /// No description provided for @subscriptionsFormFrequencyLabel.
  ///
  /// In tr, this message translates to:
  /// **'Sıklık'**
  String get subscriptionsFormFrequencyLabel;

  /// No description provided for @subscriptionsFormStartDate.
  ///
  /// In tr, this message translates to:
  /// **'Başlangıç: {date}'**
  String subscriptionsFormStartDate(Object date);

  /// No description provided for @statusUpcoming.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşan'**
  String get statusUpcoming;

  /// No description provided for @statusPaid.
  ///
  /// In tr, this message translates to:
  /// **'Ödendi'**
  String get statusPaid;

  /// No description provided for @statusOverdue.
  ///
  /// In tr, this message translates to:
  /// **'Gecikmiş'**
  String get statusOverdue;

  /// No description provided for @recurringTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tekrarlayan İşlemler'**
  String get recurringTitle;

  /// No description provided for @recurringEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Henüz tekrarlayan işlem yok.'**
  String get recurringEmpty;

  /// No description provided for @recurringNextOccurrence.
  ///
  /// In tr, this message translates to:
  /// **'Sıradaki: {date}'**
  String recurringNextOccurrence(Object date);

  /// No description provided for @recurringDeleteTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get recurringDeleteTitle;

  /// No description provided for @recurringDeleteConfirm.
  ///
  /// In tr, this message translates to:
  /// **'\"{name}\" tekrarlayan işlemini silmek istiyor musunuz?'**
  String recurringDeleteConfirm(Object name);

  /// No description provided for @recurringFormNewTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Tekrarlayan İşlem'**
  String get recurringFormNewTitle;

  /// No description provided for @recurringFormEditTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tekrarlayan İşlemi Düzenle'**
  String get recurringFormEditTitle;

  /// No description provided for @recurringFormNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ad'**
  String get recurringFormNameLabel;

  /// No description provided for @recurringFormNameRequired.
  ///
  /// In tr, this message translates to:
  /// **'Ad girin'**
  String get recurringFormNameRequired;

  /// No description provided for @recurringFormDescriptionLabel.
  ///
  /// In tr, this message translates to:
  /// **'Açıklama (opsiyonel)'**
  String get recurringFormDescriptionLabel;

  /// No description provided for @recurringFormAmountLabel.
  ///
  /// In tr, this message translates to:
  /// **'Tutar'**
  String get recurringFormAmountLabel;

  /// No description provided for @recurringFormAmountRequired.
  ///
  /// In tr, this message translates to:
  /// **'Geçerli tutar girin'**
  String get recurringFormAmountRequired;

  /// No description provided for @recurringFormSelectCurrency.
  ///
  /// In tr, this message translates to:
  /// **'Para birimi seçin'**
  String get recurringFormSelectCurrency;

  /// No description provided for @recurringFormFrequencyLabel.
  ///
  /// In tr, this message translates to:
  /// **'Sıklık'**
  String get recurringFormFrequencyLabel;

  /// No description provided for @recurringFormStartDate.
  ///
  /// In tr, this message translates to:
  /// **'Başlangıç: {date}'**
  String recurringFormStartDate(Object date);

  /// No description provided for @recurringFormEndDateOptional.
  ///
  /// In tr, this message translates to:
  /// **'Bitiş tarihi (opsiyonel)'**
  String get recurringFormEndDateOptional;

  /// No description provided for @recurringFormEndDate.
  ///
  /// In tr, this message translates to:
  /// **'Bitiş: {date}'**
  String recurringFormEndDate(Object date);

  /// No description provided for @frequencyDaily.
  ///
  /// In tr, this message translates to:
  /// **'Günlük'**
  String get frequencyDaily;

  /// No description provided for @frequencyWeekly.
  ///
  /// In tr, this message translates to:
  /// **'Haftalık'**
  String get frequencyWeekly;

  /// No description provided for @frequencyMonthly.
  ///
  /// In tr, this message translates to:
  /// **'Aylık'**
  String get frequencyMonthly;

  /// No description provided for @frequencyYearly.
  ///
  /// In tr, this message translates to:
  /// **'Yıllık'**
  String get frequencyYearly;

  /// No description provided for @frequencyLastDayOfTheMonth.
  ///
  /// In tr, this message translates to:
  /// **'Ayın Son Günü'**
  String get frequencyLastDayOfTheMonth;

  /// No description provided for @frequencyFirstBusinessDayOfTheMonth.
  ///
  /// In tr, this message translates to:
  /// **'Ayın İlk İş Günü'**
  String get frequencyFirstBusinessDayOfTheMonth;

  /// No description provided for @frequencyLastBusinessDayOfTheMonth.
  ///
  /// In tr, this message translates to:
  /// **'Ayın Son İş Günü'**
  String get frequencyLastBusinessDayOfTheMonth;

  /// No description provided for @frequencyXThOfTheMonth.
  ///
  /// In tr, this message translates to:
  /// **'Ayın Belirli Günü'**
  String get frequencyXThOfTheMonth;

  /// No description provided for @frequencyIntervalDayOfMonth.
  ///
  /// In tr, this message translates to:
  /// **'Ayın kaçında (1-31)'**
  String get frequencyIntervalDayOfMonth;

  /// No description provided for @frequencyIntervalRepeatEvery.
  ///
  /// In tr, this message translates to:
  /// **'Kaç birimde bir tekrarlasın'**
  String get frequencyIntervalRepeatEvery;

  /// No description provided for @reportsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Raporlar'**
  String get reportsTitle;

  /// No description provided for @reportsThisMonth.
  ///
  /// In tr, this message translates to:
  /// **'Bu Ay'**
  String get reportsThisMonth;

  /// No description provided for @reportsLastMonth.
  ///
  /// In tr, this message translates to:
  /// **'Geçen Ay'**
  String get reportsLastMonth;

  /// No description provided for @reportsLast30Days.
  ///
  /// In tr, this message translates to:
  /// **'Son 30 Gün'**
  String get reportsLast30Days;

  /// No description provided for @reportsPeriodSummaryTitle.
  ///
  /// In tr, this message translates to:
  /// **'Dönem Özeti'**
  String get reportsPeriodSummaryTitle;

  /// No description provided for @reportsIncome.
  ///
  /// In tr, this message translates to:
  /// **'Gelir'**
  String get reportsIncome;

  /// No description provided for @reportsExpense.
  ///
  /// In tr, this message translates to:
  /// **'Gider'**
  String get reportsExpense;

  /// No description provided for @reportsNet.
  ///
  /// In tr, this message translates to:
  /// **'Net'**
  String get reportsNet;

  /// No description provided for @reportsCategorySpendingTitle.
  ///
  /// In tr, this message translates to:
  /// **'Harcama Dağılımı'**
  String get reportsCategorySpendingTitle;

  /// No description provided for @reportsNoExpenseThisPeriod.
  ///
  /// In tr, this message translates to:
  /// **'Bu dönem için harcama kaydı yok.'**
  String get reportsNoExpenseThisPeriod;

  /// No description provided for @reportsDetailedTitle.
  ///
  /// In tr, this message translates to:
  /// **'Detaylı Rapor'**
  String get reportsDetailedTitle;

  /// No description provided for @reportsCategorizedTab.
  ///
  /// In tr, this message translates to:
  /// **'Kategorize'**
  String get reportsCategorizedTab;

  /// No description provided for @reportsNonCategorizedTab.
  ///
  /// In tr, this message translates to:
  /// **'Kategorize Edilmemiş'**
  String get reportsNonCategorizedTab;

  /// No description provided for @reportsFilterType.
  ///
  /// In tr, this message translates to:
  /// **'İşlem Türü'**
  String get reportsFilterType;

  /// No description provided for @reportsFilterLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kategori'**
  String get reportsFilterLabel;

  /// No description provided for @reportsNoLabel.
  ///
  /// In tr, this message translates to:
  /// **'Etiketsiz'**
  String get reportsNoLabel;

  /// No description provided for @reportsNoData.
  ///
  /// In tr, this message translates to:
  /// **'Seçili filtreler için veri bulunamadı.'**
  String get reportsNoData;

  /// No description provided for @reportsColumnTerm.
  ///
  /// In tr, this message translates to:
  /// **'Dönem'**
  String get reportsColumnTerm;

  /// No description provided for @reportsColumnLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kategori'**
  String get reportsColumnLabel;

  /// No description provided for @reportsColumnType.
  ///
  /// In tr, this message translates to:
  /// **'Tür'**
  String get reportsColumnType;

  /// No description provided for @reportsColumnCurrency.
  ///
  /// In tr, this message translates to:
  /// **'Para Birimi'**
  String get reportsColumnCurrency;

  /// No description provided for @reportsColumnAmount.
  ///
  /// In tr, this message translates to:
  /// **'Tutar'**
  String get reportsColumnAmount;

  /// No description provided for @settingsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get settingsTitle;

  /// No description provided for @settingsPlansTitle.
  ///
  /// In tr, this message translates to:
  /// **'Paketler'**
  String get settingsPlansTitle;

  /// No description provided for @settingsFree.
  ///
  /// In tr, this message translates to:
  /// **'Ücretsiz'**
  String get settingsFree;

  /// No description provided for @settingsLanguage.
  ///
  /// In tr, this message translates to:
  /// **'Dil'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageTurkish.
  ///
  /// In tr, this message translates to:
  /// **'Türkçe'**
  String get settingsLanguageTurkish;

  /// No description provided for @settingsLanguageEnglish.
  ///
  /// In tr, this message translates to:
  /// **'English'**
  String get settingsLanguageEnglish;

  /// No description provided for @settingsLogout.
  ///
  /// In tr, this message translates to:
  /// **'Çıkış Yap'**
  String get settingsLogout;

  /// No description provided for @planFreeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ücretsiz Plan'**
  String get planFreeTitle;

  /// No description provided for @planFreeDescription.
  ///
  /// In tr, this message translates to:
  /// **'Temel özelliklerle sınırlı kullanım'**
  String get planFreeDescription;

  /// No description provided for @emailLabel.
  ///
  /// In tr, this message translates to:
  /// **'E-posta'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In tr, this message translates to:
  /// **'Şifre'**
  String get passwordLabel;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
