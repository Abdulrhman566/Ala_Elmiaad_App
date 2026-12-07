// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Ala Elmiaad';

  @override
  String get tagline => 'Keep your car and motorbike maintenance on schedule';

  @override
  String get login => 'Log in';

  @override
  String get signup => 'Create account';

  @override
  String get logout => 'Log out';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get fullName => 'Full name';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle => 'Log in to follow your vehicles\' maintenance';

  @override
  String get signupTitle => 'Create your account';

  @override
  String get signupSubtitle =>
      'Start tracking your vehicle maintenance in minutes';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get language => 'Language';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get invalidEmail => 'Enter a valid email address';

  @override
  String passwordTooShort(int min) {
    return 'Password must be at least $min characters';
  }

  @override
  String get passwordsMismatch => 'Passwords do not match';

  @override
  String get errInvalidEmail => 'The email address is not valid.';

  @override
  String get errUserDisabled => 'This account has been disabled.';

  @override
  String get errUserNotFound => 'No account found with these details.';

  @override
  String get errWrongPassword => 'Email or password is incorrect.';

  @override
  String get errEmailInUse => 'This email is already registered.';

  @override
  String get errWeakPassword => 'The password is too weak.';

  @override
  String get errNetwork => 'No internet connection. Please try again.';

  @override
  String get errTooManyRequests => 'Too many attempts. Please try again later.';

  @override
  String get errPermission => 'You do not have permission for this action.';

  @override
  String get errOperationNotAllowed =>
      'Email sign-in is not enabled for this app.';

  @override
  String get errCache => 'Could not read or save data on this device.';

  @override
  String get errUnknown => 'Something went wrong. Please try again.';

  @override
  String get tabHome => 'Home';

  @override
  String get tabHistory => 'History';

  @override
  String get tabReminders => 'Reminders';

  @override
  String get tabMap => 'Map';

  @override
  String welcomeUser(String name) {
    return 'Welcome, $name';
  }

  @override
  String get addNew => 'Add';

  @override
  String get activeVehicle => 'Active';

  @override
  String get addPlan => 'Add plan';

  @override
  String get addVehicle => 'Add vehicle';

  @override
  String get allCategories => 'All';

  @override
  String get allVehicles => 'All vehicles';

  @override
  String get allowLocation => 'Allow location';

  @override
  String get applyTemplates => 'Use ready-made plans';

  @override
  String get applyTemplatesHint =>
      'Adds typical intervals for this vehicle type. You can edit each one.';

  @override
  String get brand => 'Brand';

  @override
  String get cancel => 'Cancel';

  @override
  String get catAirFilter => 'Air filter';

  @override
  String get catBattery => 'Battery';

  @override
  String get catBrakes => 'Brakes';

  @override
  String get catChain => 'Chain';

  @override
  String get catOil => 'Engine oil';

  @override
  String get catOilFilter => 'Oil filter';

  @override
  String get catOther => 'Other';

  @override
  String get catTires => 'Tires';

  @override
  String get cost => 'Cost';

  @override
  String get currentOdometer => 'Current odometer';

  @override
  String get date => 'Date';

  @override
  String daysLeft(int days) {
    return '$days days left';
  }

  @override
  String get delete => 'Delete';

  @override
  String deletePlanMessage(String name) {
    return 'Delete the plan \"$name\" and its reminder?';
  }

  @override
  String get deletePlanTitle => 'Delete plan?';

  @override
  String get deleteRecordMessage => 'This record will be deleted for good.';

  @override
  String get deleteRecordTitle => 'Delete record?';

  @override
  String deleteVehicleMessage(String name) {
    return '$name and all its records, plans and reminders will be deleted.';
  }

  @override
  String get deleteVehicleTitle => 'Delete vehicle?';

  @override
  String distanceKm(String km) {
    return '$km km away';
  }

  @override
  String get edit => 'Edit';

  @override
  String get editMaintenance => 'Edit maintenance';

  @override
  String get editPlan => 'Edit plan';

  @override
  String get editVehicle => 'Edit vehicle';

  @override
  String get errInvalidOdometer =>
      'The odometer cannot be lower than the current reading.';

  @override
  String everyKm(String km) {
    return 'Every $km km';
  }

  @override
  String everyMonths(int months) {
    return 'Every $months months';
  }

  @override
  String get intervalKmLabel => 'Every how many km (optional)';

  @override
  String get intervalMonthsLabel => 'Every how many months (optional)';

  @override
  String get invalidNumber => 'Enter a valid number';

  @override
  String get invalidYear => 'Enter a valid year';

  @override
  String kmLeft(String km) {
    return '$km km left';
  }

  @override
  String get kmUnit => 'km';

  @override
  String kmValue(String km) {
    return '$km km';
  }

  @override
  String get lastMaintenance => 'Last maintenance';

  @override
  String get lastService => 'Last time it was done';

  @override
  String get locationDenied =>
      'Location is off, so showing centers without distance. Search by name or area above.';

  @override
  String get locationDeniedForever =>
      'Location permission is blocked. Enable it in settings, or search by name or area above.';

  @override
  String get locationServiceOff =>
      'Location services are turned off. Turn them on, or search by name or area above.';

  @override
  String get logMaintenance => 'Log maintenance';

  @override
  String get maintenancePlans => 'Maintenance plans';

  @override
  String get maintenanceSaved => 'Maintenance saved';

  @override
  String get maintenanceType => 'Maintenance type';

  @override
  String get makeActive => 'Make active';

  @override
  String get markDone => 'Done';

  @override
  String get model => 'Model';

  @override
  String moneyValue(String amount) {
    return '$amount EGP';
  }

  @override
  String get myGarage => 'My garage';

  @override
  String get noCentersFound => 'No service centers match your search.';

  @override
  String get noHistoryMessage =>
      'Log your first maintenance to start your history.';

  @override
  String get noHistoryTitle => 'No maintenance records yet';

  @override
  String get noPlansMessage =>
      'Add a plan or use the ready-made ones to get reminders.';

  @override
  String get noPlansTitle => 'No plans yet';

  @override
  String get noRemindersInFilter => 'No reminders in this status.';

  @override
  String get noRemindersMessage =>
      'Reminders appear once you add a maintenance plan.';

  @override
  String get noRemindersTitle => 'No reminders yet';

  @override
  String get noVehiclesMessage =>
      'Add your car or motorcycle to start tracking maintenance.';

  @override
  String get noVehiclesTitle => 'No vehicles yet';

  @override
  String get notesOptional => 'Notes (optional)';

  @override
  String get notifActionDone => 'Done';

  @override
  String get notifActionSnooze => 'Remind me tomorrow';

  @override
  String get notifChannelDescription =>
      'Maintenance reminders for your vehicles';

  @override
  String get notifChannelName => 'Maintenance reminders';

  @override
  String notifDueTodayBody(String vehicle) {
    return '$vehicle: maintenance is due today.';
  }

  @override
  String notifDueTodayTitle(String category) {
    return '$category is due today';
  }

  @override
  String notifLateBody(String vehicle) {
    return '$vehicle: this maintenance is overdue.';
  }

  @override
  String notifLateTitle(String category) {
    return '$category is overdue';
  }

  @override
  String notifSoonBody(String vehicle) {
    return '$vehicle: maintenance is coming up soon.';
  }

  @override
  String notifSoonTitle(String category) {
    return '$category is coming up';
  }

  @override
  String get odometerAtService => 'Odometer at service';

  @override
  String odometerHelper(String km) {
    return 'Current reading: $km';
  }

  @override
  String odometerNow(String km) {
    return 'Odometer: $km';
  }

  @override
  String get odometerUpdated => 'Odometer updated, reminders recalculated';

  @override
  String get offlineNoPending => 'You are offline. Using saved data.';

  @override
  String offlinePending(int count) {
    return 'You are offline. $count changes will sync when you reconnect.';
  }

  @override
  String get openSettings => 'Open settings';

  @override
  String overdueDays(int days) {
    return 'Overdue by $days days';
  }

  @override
  String overdueKm(String km) {
    return 'Overdue by $km km';
  }

  @override
  String pendingSync(int count) {
    return '$count changes waiting to sync';
  }

  @override
  String get periodAll => 'All time';

  @override
  String get periodLast3Months => 'Last 3 months';

  @override
  String get periodThisMonth => 'This month';

  @override
  String get periodThisYear => 'This year';

  @override
  String get planNeedsInterval => 'Enter kilometers, months, or both.';

  @override
  String get plateOptional => 'Plate number (optional)';

  @override
  String recordsCount(int count) {
    return '$count records';
  }

  @override
  String get reminderOn => 'Remind me';

  @override
  String get repeatEvery => 'Repeat';

  @override
  String get retry => 'Try again';

  @override
  String get save => 'Save';

  @override
  String get searchCenters => 'Search by name or area';

  @override
  String get statPlans => 'Plans';

  @override
  String get statRecords => 'Records';

  @override
  String get statTotalCost => 'Total cost';

  @override
  String get statusLate => 'Overdue';

  @override
  String get statusOk => 'Good';

  @override
  String get statusSoon => 'Soon';

  @override
  String get statusSummary => 'Status';

  @override
  String get switchVehicle => 'Switch vehicle';

  @override
  String get syncNow => 'Sync now';

  @override
  String get syncing => 'Syncing...';

  @override
  String get templatesApplied => 'Plans added';

  @override
  String get thisMonthCost => 'This month';

  @override
  String get totalCost => 'Total cost';

  @override
  String get upcomingMaintenance => 'Upcoming maintenance';

  @override
  String get update => 'Update';

  @override
  String get updateOdometer => 'Update odometer';

  @override
  String get vehicle => 'Vehicle';

  @override
  String get vehicleCar => 'Car';

  @override
  String get vehicleDetails => 'Vehicle details';

  @override
  String get vehicleMotorcycle => 'Motorcycle';

  @override
  String get year => 'Year';
}
