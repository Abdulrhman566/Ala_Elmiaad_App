import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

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
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Ala Elmiaad'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Keep your car and motorbike maintenance on schedule'**
  String get tagline;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get login;

  /// No description provided for @signup.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get signup;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to follow your vehicles\' maintenance'**
  String get loginSubtitle;

  /// No description provided for @signupTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get signupTitle;

  /// No description provided for @signupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Start tracking your vehicle maintenance in minutes'**
  String get signupSubtitle;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get noAccount;

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccount;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @fieldRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get fieldRequired;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get invalidEmail;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least {min} characters'**
  String passwordTooShort(int min);

  /// No description provided for @passwordsMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsMismatch;

  /// No description provided for @errInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'The email address is not valid.'**
  String get errInvalidEmail;

  /// No description provided for @errUserDisabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled.'**
  String get errUserDisabled;

  /// No description provided for @errUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'No account found with these details.'**
  String get errUserNotFound;

  /// No description provided for @errWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Email or password is incorrect.'**
  String get errWrongPassword;

  /// No description provided for @errEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered.'**
  String get errEmailInUse;

  /// No description provided for @errWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'The password is too weak.'**
  String get errWeakPassword;

  /// No description provided for @errNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Please try again.'**
  String get errNetwork;

  /// No description provided for @errTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please try again later.'**
  String get errTooManyRequests;

  /// No description provided for @errPermission.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission for this action.'**
  String get errPermission;

  /// No description provided for @errOperationNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Email sign-in is not enabled for this app.'**
  String get errOperationNotAllowed;

  /// No description provided for @errCache.
  ///
  /// In en, this message translates to:
  /// **'Could not read or save data on this device.'**
  String get errCache;

  /// No description provided for @errUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errUnknown;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get tabHistory;

  /// No description provided for @tabReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get tabReminders;

  /// No description provided for @tabMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get tabMap;

  /// No description provided for @welcomeUser.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}'**
  String welcomeUser(String name);

  /// No description provided for @addNew.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addNew;

  /// No description provided for @activeVehicle.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeVehicle;

  /// No description provided for @addPlan.
  ///
  /// In en, this message translates to:
  /// **'Add plan'**
  String get addPlan;

  /// No description provided for @addVehicle.
  ///
  /// In en, this message translates to:
  /// **'Add vehicle'**
  String get addVehicle;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allCategories;

  /// No description provided for @allVehicles.
  ///
  /// In en, this message translates to:
  /// **'All vehicles'**
  String get allVehicles;

  /// No description provided for @allowLocation.
  ///
  /// In en, this message translates to:
  /// **'Allow location'**
  String get allowLocation;

  /// No description provided for @applyTemplates.
  ///
  /// In en, this message translates to:
  /// **'Use ready-made plans'**
  String get applyTemplates;

  /// No description provided for @applyTemplatesHint.
  ///
  /// In en, this message translates to:
  /// **'Adds typical intervals for this vehicle type. You can edit each one.'**
  String get applyTemplatesHint;

  /// No description provided for @brand.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get brand;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @catAirFilter.
  ///
  /// In en, this message translates to:
  /// **'Air filter'**
  String get catAirFilter;

  /// No description provided for @catBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get catBattery;

  /// No description provided for @catBrakes.
  ///
  /// In en, this message translates to:
  /// **'Brakes'**
  String get catBrakes;

  /// No description provided for @catChain.
  ///
  /// In en, this message translates to:
  /// **'Chain'**
  String get catChain;

  /// No description provided for @catOil.
  ///
  /// In en, this message translates to:
  /// **'Engine oil'**
  String get catOil;

  /// No description provided for @catOilFilter.
  ///
  /// In en, this message translates to:
  /// **'Oil filter'**
  String get catOilFilter;

  /// No description provided for @catOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get catOther;

  /// No description provided for @catTires.
  ///
  /// In en, this message translates to:
  /// **'Tires'**
  String get catTires;

  /// No description provided for @cost.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get cost;

  /// No description provided for @currentOdometer.
  ///
  /// In en, this message translates to:
  /// **'Current odometer'**
  String get currentOdometer;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @daysLeft.
  ///
  /// In en, this message translates to:
  /// **'{days} days left'**
  String daysLeft(int days);

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deletePlanMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete the plan \"{name}\" and its reminder?'**
  String deletePlanMessage(String name);

  /// No description provided for @deletePlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete plan?'**
  String get deletePlanTitle;

  /// No description provided for @deleteRecordMessage.
  ///
  /// In en, this message translates to:
  /// **'This record will be deleted for good.'**
  String get deleteRecordMessage;

  /// No description provided for @deleteRecordTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete record?'**
  String get deleteRecordTitle;

  /// No description provided for @deleteVehicleMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} and all its records, plans and reminders will be deleted.'**
  String deleteVehicleMessage(String name);

  /// No description provided for @deleteVehicleTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete vehicle?'**
  String get deleteVehicleTitle;

  /// No description provided for @distanceKm.
  ///
  /// In en, this message translates to:
  /// **'{km} km away'**
  String distanceKm(String km);

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @editMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Edit maintenance'**
  String get editMaintenance;

  /// No description provided for @editPlan.
  ///
  /// In en, this message translates to:
  /// **'Edit plan'**
  String get editPlan;

  /// No description provided for @editVehicle.
  ///
  /// In en, this message translates to:
  /// **'Edit vehicle'**
  String get editVehicle;

  /// No description provided for @errInvalidOdometer.
  ///
  /// In en, this message translates to:
  /// **'The odometer cannot be lower than the current reading.'**
  String get errInvalidOdometer;

  /// No description provided for @everyKm.
  ///
  /// In en, this message translates to:
  /// **'Every {km} km'**
  String everyKm(String km);

  /// No description provided for @everyMonths.
  ///
  /// In en, this message translates to:
  /// **'Every {months} months'**
  String everyMonths(int months);

  /// No description provided for @intervalKmLabel.
  ///
  /// In en, this message translates to:
  /// **'Every how many km (optional)'**
  String get intervalKmLabel;

  /// No description provided for @intervalMonthsLabel.
  ///
  /// In en, this message translates to:
  /// **'Every how many months (optional)'**
  String get intervalMonthsLabel;

  /// No description provided for @invalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get invalidNumber;

  /// No description provided for @invalidYear.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid year'**
  String get invalidYear;

  /// No description provided for @kmLeft.
  ///
  /// In en, this message translates to:
  /// **'{km} km left'**
  String kmLeft(String km);

  /// No description provided for @kmUnit.
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get kmUnit;

  /// No description provided for @kmValue.
  ///
  /// In en, this message translates to:
  /// **'{km} km'**
  String kmValue(String km);

  /// No description provided for @lastMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Last maintenance'**
  String get lastMaintenance;

  /// No description provided for @lastService.
  ///
  /// In en, this message translates to:
  /// **'Last time it was done'**
  String get lastService;

  /// No description provided for @locationDenied.
  ///
  /// In en, this message translates to:
  /// **'Location is off, so showing centers without distance. Search by name or area above.'**
  String get locationDenied;

  /// No description provided for @locationDeniedForever.
  ///
  /// In en, this message translates to:
  /// **'Location permission is blocked. Enable it in settings, or search by name or area above.'**
  String get locationDeniedForever;

  /// No description provided for @locationServiceOff.
  ///
  /// In en, this message translates to:
  /// **'Location services are turned off. Turn them on, or search by name or area above.'**
  String get locationServiceOff;

  /// No description provided for @logMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Log maintenance'**
  String get logMaintenance;

  /// No description provided for @maintenancePlans.
  ///
  /// In en, this message translates to:
  /// **'Maintenance plans'**
  String get maintenancePlans;

  /// No description provided for @maintenanceSaved.
  ///
  /// In en, this message translates to:
  /// **'Maintenance saved'**
  String get maintenanceSaved;

  /// No description provided for @maintenanceType.
  ///
  /// In en, this message translates to:
  /// **'Maintenance type'**
  String get maintenanceType;

  /// No description provided for @makeActive.
  ///
  /// In en, this message translates to:
  /// **'Make active'**
  String get makeActive;

  /// No description provided for @markDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get markDone;

  /// No description provided for @model.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get model;

  /// No description provided for @moneyValue.
  ///
  /// In en, this message translates to:
  /// **'{amount} EGP'**
  String moneyValue(String amount);

  /// No description provided for @myGarage.
  ///
  /// In en, this message translates to:
  /// **'My garage'**
  String get myGarage;

  /// No description provided for @noCentersFound.
  ///
  /// In en, this message translates to:
  /// **'No service centers match your search.'**
  String get noCentersFound;

  /// No description provided for @noHistoryMessage.
  ///
  /// In en, this message translates to:
  /// **'Log your first maintenance to start your history.'**
  String get noHistoryMessage;

  /// No description provided for @noHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'No maintenance records yet'**
  String get noHistoryTitle;

  /// No description provided for @noPlansMessage.
  ///
  /// In en, this message translates to:
  /// **'Add a plan or use the ready-made ones to get reminders.'**
  String get noPlansMessage;

  /// No description provided for @noPlansTitle.
  ///
  /// In en, this message translates to:
  /// **'No plans yet'**
  String get noPlansTitle;

  /// No description provided for @noRemindersInFilter.
  ///
  /// In en, this message translates to:
  /// **'No reminders in this status.'**
  String get noRemindersInFilter;

  /// No description provided for @noRemindersMessage.
  ///
  /// In en, this message translates to:
  /// **'Reminders appear once you add a maintenance plan.'**
  String get noRemindersMessage;

  /// No description provided for @noRemindersTitle.
  ///
  /// In en, this message translates to:
  /// **'No reminders yet'**
  String get noRemindersTitle;

  /// No description provided for @noVehiclesMessage.
  ///
  /// In en, this message translates to:
  /// **'Add your car or motorcycle to start tracking maintenance.'**
  String get noVehiclesMessage;

  /// No description provided for @noVehiclesTitle.
  ///
  /// In en, this message translates to:
  /// **'No vehicles yet'**
  String get noVehiclesTitle;

  /// No description provided for @notesOptional.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get notesOptional;

  /// No description provided for @notifActionDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get notifActionDone;

  /// No description provided for @notifActionSnooze.
  ///
  /// In en, this message translates to:
  /// **'Remind me tomorrow'**
  String get notifActionSnooze;

  /// No description provided for @notifChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Maintenance reminders for your vehicles'**
  String get notifChannelDescription;

  /// No description provided for @notifChannelName.
  ///
  /// In en, this message translates to:
  /// **'Maintenance reminders'**
  String get notifChannelName;

  /// No description provided for @notifDueTodayBody.
  ///
  /// In en, this message translates to:
  /// **'{vehicle}: maintenance is due today.'**
  String notifDueTodayBody(String vehicle);

  /// No description provided for @notifDueTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'{category} is due today'**
  String notifDueTodayTitle(String category);

  /// No description provided for @notifLateBody.
  ///
  /// In en, this message translates to:
  /// **'{vehicle}: this maintenance is overdue.'**
  String notifLateBody(String vehicle);

  /// No description provided for @notifLateTitle.
  ///
  /// In en, this message translates to:
  /// **'{category} is overdue'**
  String notifLateTitle(String category);

  /// No description provided for @notifSoonBody.
  ///
  /// In en, this message translates to:
  /// **'{vehicle}: maintenance is coming up soon.'**
  String notifSoonBody(String vehicle);

  /// No description provided for @notifSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'{category} is coming up'**
  String notifSoonTitle(String category);

  /// No description provided for @odometerAtService.
  ///
  /// In en, this message translates to:
  /// **'Odometer at service'**
  String get odometerAtService;

  /// No description provided for @odometerHelper.
  ///
  /// In en, this message translates to:
  /// **'Current reading: {km}'**
  String odometerHelper(String km);

  /// No description provided for @odometerNow.
  ///
  /// In en, this message translates to:
  /// **'Odometer: {km}'**
  String odometerNow(String km);

  /// No description provided for @odometerUpdated.
  ///
  /// In en, this message translates to:
  /// **'Odometer updated, reminders recalculated'**
  String get odometerUpdated;

  /// No description provided for @offlineNoPending.
  ///
  /// In en, this message translates to:
  /// **'You are offline. Using saved data.'**
  String get offlineNoPending;

  /// No description provided for @offlinePending.
  ///
  /// In en, this message translates to:
  /// **'You are offline. {count} changes will sync when you reconnect.'**
  String offlinePending(int count);

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @overdueDays.
  ///
  /// In en, this message translates to:
  /// **'Overdue by {days} days'**
  String overdueDays(int days);

  /// No description provided for @overdueKm.
  ///
  /// In en, this message translates to:
  /// **'Overdue by {km} km'**
  String overdueKm(String km);

  /// No description provided for @pendingSync.
  ///
  /// In en, this message translates to:
  /// **'{count} changes waiting to sync'**
  String pendingSync(int count);

  /// No description provided for @periodAll.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get periodAll;

  /// No description provided for @periodLast3Months.
  ///
  /// In en, this message translates to:
  /// **'Last 3 months'**
  String get periodLast3Months;

  /// No description provided for @periodThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get periodThisMonth;

  /// No description provided for @periodThisYear.
  ///
  /// In en, this message translates to:
  /// **'This year'**
  String get periodThisYear;

  /// No description provided for @planNeedsInterval.
  ///
  /// In en, this message translates to:
  /// **'Enter kilometers, months, or both.'**
  String get planNeedsInterval;

  /// No description provided for @plateOptional.
  ///
  /// In en, this message translates to:
  /// **'Plate number (optional)'**
  String get plateOptional;

  /// No description provided for @recordsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} records'**
  String recordsCount(int count);

  /// No description provided for @reminderOn.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get reminderOn;

  /// No description provided for @repeatEvery.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get repeatEvery;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @searchCenters.
  ///
  /// In en, this message translates to:
  /// **'Search by name or area'**
  String get searchCenters;

  /// No description provided for @statPlans.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get statPlans;

  /// No description provided for @statRecords.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get statRecords;

  /// No description provided for @statTotalCost.
  ///
  /// In en, this message translates to:
  /// **'Total cost'**
  String get statTotalCost;

  /// No description provided for @statusLate.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get statusLate;

  /// No description provided for @statusOk.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get statusOk;

  /// No description provided for @statusSoon.
  ///
  /// In en, this message translates to:
  /// **'Soon'**
  String get statusSoon;

  /// No description provided for @statusSummary.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusSummary;

  /// No description provided for @switchVehicle.
  ///
  /// In en, this message translates to:
  /// **'Switch vehicle'**
  String get switchVehicle;

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// No description provided for @syncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get syncing;

  /// No description provided for @templatesApplied.
  ///
  /// In en, this message translates to:
  /// **'Plans added'**
  String get templatesApplied;

  /// No description provided for @thisMonthCost.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get thisMonthCost;

  /// No description provided for @totalCost.
  ///
  /// In en, this message translates to:
  /// **'Total cost'**
  String get totalCost;

  /// No description provided for @upcomingMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Upcoming maintenance'**
  String get upcomingMaintenance;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @updateOdometer.
  ///
  /// In en, this message translates to:
  /// **'Update odometer'**
  String get updateOdometer;

  /// No description provided for @vehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get vehicle;

  /// No description provided for @vehicleCar.
  ///
  /// In en, this message translates to:
  /// **'Car'**
  String get vehicleCar;

  /// No description provided for @vehicleDetails.
  ///
  /// In en, this message translates to:
  /// **'Vehicle details'**
  String get vehicleDetails;

  /// No description provided for @vehicleMotorcycle.
  ///
  /// In en, this message translates to:
  /// **'Motorcycle'**
  String get vehicleMotorcycle;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
