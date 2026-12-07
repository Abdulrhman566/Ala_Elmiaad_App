// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'على الميعاد';

  @override
  String get tagline => 'خلّي صيانة عربيتك وموتوسيكلك في معادها';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get signup => 'إنشاء حساب';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get fullName => 'الاسم بالكامل';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get loginTitle => 'أهلاً بعودتك';

  @override
  String get loginSubtitle => 'سجّل دخولك علشان تتابع صيانة مركباتك';

  @override
  String get signupTitle => 'أنشئ حسابك';

  @override
  String get signupSubtitle => 'ابدأ متابعة صيانة مركباتك في دقايق';

  @override
  String get noAccount => 'ليس لديك حساب؟';

  @override
  String get haveAccount => 'لديك حساب بالفعل؟';

  @override
  String get language => 'اللغة';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get fieldRequired => 'هذا الحقل مطلوب';

  @override
  String get invalidEmail => 'اكتب بريد إلكتروني صحيح';

  @override
  String passwordTooShort(int min) {
    return 'كلمة المرور لازم تكون $min حروف على الأقل';
  }

  @override
  String get passwordsMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get errInvalidEmail => 'البريد الإلكتروني غير صالح.';

  @override
  String get errUserDisabled => 'تم تعطيل هذا الحساب.';

  @override
  String get errUserNotFound => 'مفيش حساب بالبيانات دي.';

  @override
  String get errWrongPassword => 'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get errEmailInUse => 'هذا البريد مسجّل بالفعل.';

  @override
  String get errWeakPassword => 'كلمة المرور ضعيفة.';

  @override
  String get errNetwork => 'مفيش اتصال بالإنترنت. حاول تاني.';

  @override
  String get errTooManyRequests => 'محاولات كتير. حاول بعد شوية.';

  @override
  String get errPermission => 'ليس لديك صلاحية لتنفيذ هذا الإجراء.';

  @override
  String get errOperationNotAllowed =>
      'تسجيل الدخول بالبريد غير مفعّل للتطبيق.';

  @override
  String get errCache => 'تعذّر قراءة أو حفظ البيانات على الجهاز.';

  @override
  String get errUnknown => 'حصل خطأ. حاول مرة تانية.';

  @override
  String get tabHome => 'الرئيسية';

  @override
  String get tabHistory => 'السجل';

  @override
  String get tabReminders => 'التذكيرات';

  @override
  String get tabMap => 'الخريطة';

  @override
  String welcomeUser(String name) {
    return 'أهلاً، $name';
  }

  @override
  String get addNew => 'إضافة';

  @override
  String get activeVehicle => 'النشطة';

  @override
  String get addPlan => 'إضافة خطة';

  @override
  String get addVehicle => 'إضافة مركبة';

  @override
  String get allCategories => 'الكل';

  @override
  String get allVehicles => 'كل المركبات';

  @override
  String get allowLocation => 'السماح بالموقع';

  @override
  String get applyTemplates => 'استخدم خطط جاهزة';

  @override
  String get applyTemplatesHint =>
      'بتضيف فترات صيانة معتادة لنوع مركبتك، وتقدر تعدّل كل واحدة.';

  @override
  String get brand => 'الماركة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get catAirFilter => 'فلتر الهواء';

  @override
  String get catBattery => 'البطارية';

  @override
  String get catBrakes => 'الفرامل';

  @override
  String get catChain => 'الجنزير';

  @override
  String get catOil => 'زيت المحرك';

  @override
  String get catOilFilter => 'فلتر الزيت';

  @override
  String get catOther => 'أخرى';

  @override
  String get catTires => 'الإطارات';

  @override
  String get cost => 'التكلفة';

  @override
  String get currentOdometer => 'قراءة العداد الحالية';

  @override
  String get date => 'التاريخ';

  @override
  String daysLeft(int days) {
    return 'باقي $days يوم';
  }

  @override
  String get delete => 'حذف';

  @override
  String deletePlanMessage(String name) {
    return 'هتحذف خطة \"$name\" والتذكير بتاعها؟';
  }

  @override
  String get deletePlanTitle => 'حذف الخطة؟';

  @override
  String get deleteRecordMessage => 'السجل ده هيتحذف نهائياً.';

  @override
  String get deleteRecordTitle => 'حذف السجل؟';

  @override
  String deleteVehicleMessage(String name) {
    return '$name وكل سجلاتها وخططها وتذكيراتها هتتحذف.';
  }

  @override
  String get deleteVehicleTitle => 'حذف المركبة؟';

  @override
  String distanceKm(String km) {
    return 'على بعد $km كم';
  }

  @override
  String get edit => 'تعديل';

  @override
  String get editMaintenance => 'تعديل الصيانة';

  @override
  String get editPlan => 'تعديل الخطة';

  @override
  String get editVehicle => 'تعديل المركبة';

  @override
  String get errInvalidOdometer =>
      'العداد ما ينفعش يكون أقل من القراءة الحالية.';

  @override
  String everyKm(String km) {
    return 'كل $km كم';
  }

  @override
  String everyMonths(int months) {
    return 'كل $months شهر';
  }

  @override
  String get intervalKmLabel => 'كل كام كيلومتر (اختياري)';

  @override
  String get intervalMonthsLabel => 'كل كام شهر (اختياري)';

  @override
  String get invalidNumber => 'اكتب رقم صحيح';

  @override
  String get invalidYear => 'اكتب سنة صحيحة';

  @override
  String kmLeft(String km) {
    return 'باقي $km كم';
  }

  @override
  String get kmUnit => 'كم';

  @override
  String kmValue(String km) {
    return '$km كم';
  }

  @override
  String get lastMaintenance => 'آخر صيانة';

  @override
  String get lastService => 'آخر مرة اتعملت';

  @override
  String get locationDenied =>
      'إذن الموقع مش متاح، فبنعرض المراكز من غير مسافة. ابحث بالاسم أو المنطقة فوق.';

  @override
  String get locationDeniedForever =>
      'إذن الموقع مقفول. فعّله من الإعدادات، أو ابحث بالاسم أو المنطقة فوق.';

  @override
  String get locationServiceOff =>
      'خدمة الموقع مقفولة. شغّلها، أو ابحث بالاسم أو المنطقة فوق.';

  @override
  String get logMaintenance => 'سجّل صيانة';

  @override
  String get maintenancePlans => 'خطط الصيانة';

  @override
  String get maintenanceSaved => 'اتحفظت الصيانة';

  @override
  String get maintenanceType => 'نوع الصيانة';

  @override
  String get makeActive => 'اجعلها النشطة';

  @override
  String get markDone => 'تمت';

  @override
  String get model => 'الموديل';

  @override
  String moneyValue(String amount) {
    return '$amount ج.م';
  }

  @override
  String get myGarage => 'الجراج بتاعي';

  @override
  String get noCentersFound => 'مفيش مراكز مطابقة للبحث.';

  @override
  String get noHistoryMessage => 'سجّل أول صيانة علشان يبدأ السجل.';

  @override
  String get noHistoryTitle => 'لسه مفيش صيانة متسجلة';

  @override
  String get noPlansMessage => 'أضف خطة أو استخدم الجاهزة علشان توصلك تذكيرات.';

  @override
  String get noPlansTitle => 'لسه مفيش خطط';

  @override
  String get noRemindersInFilter => 'مفيش تذكيرات بالحالة دي.';

  @override
  String get noRemindersMessage => 'التذكيرات بتظهر أول ما تضيف خطة صيانة.';

  @override
  String get noRemindersTitle => 'لسه مفيش تذكيرات';

  @override
  String get noVehiclesMessage =>
      'أضف عربيتك أو موتوسيكلك علشان تبدأ متابعة الصيانة.';

  @override
  String get noVehiclesTitle => 'لسه مفيش مركبات';

  @override
  String get notesOptional => 'ملاحظات (اختياري)';

  @override
  String get notifActionDone => 'تمت';

  @override
  String get notifActionSnooze => 'ذكّرني بكرة';

  @override
  String get notifChannelDescription => 'تذكيرات صيانة مركباتك';

  @override
  String get notifChannelName => 'تذكيرات الصيانة';

  @override
  String notifDueTodayBody(String vehicle) {
    return '$vehicle: معاد الصيانة النهاردة.';
  }

  @override
  String notifDueTodayTitle(String category) {
    return '$category معادها النهاردة';
  }

  @override
  String notifLateBody(String vehicle) {
    return '$vehicle: الصيانة دي متأخرة.';
  }

  @override
  String notifLateTitle(String category) {
    return '$category متأخرة';
  }

  @override
  String notifSoonBody(String vehicle) {
    return '$vehicle: معاد الصيانة قرّب.';
  }

  @override
  String notifSoonTitle(String category) {
    return '$category قرّبت';
  }

  @override
  String get odometerAtService => 'قراءة العداد وقت الصيانة';

  @override
  String odometerHelper(String km) {
    return 'القراءة الحالية: $km';
  }

  @override
  String odometerNow(String km) {
    return 'العداد: $km';
  }

  @override
  String get odometerUpdated => 'اتحدّث العداد واتحسبت التذكيرات';

  @override
  String get offlineNoPending => 'أنت أوفلاين. بنستخدم البيانات المحفوظة.';

  @override
  String offlinePending(int count) {
    return 'أنت أوفلاين. $count تغييرات هتتزامن لما النت يرجع.';
  }

  @override
  String get openSettings => 'افتح الإعدادات';

  @override
  String overdueDays(int days) {
    return 'متأخر $days يوم';
  }

  @override
  String overdueKm(String km) {
    return 'متأخر $km كم';
  }

  @override
  String pendingSync(int count) {
    return '$count تغييرات مستنية المزامنة';
  }

  @override
  String get periodAll => 'كل الفترات';

  @override
  String get periodLast3Months => 'آخر 3 شهور';

  @override
  String get periodThisMonth => 'الشهر ده';

  @override
  String get periodThisYear => 'السنة دي';

  @override
  String get planNeedsInterval => 'اكتب كيلومترات أو شهور أو الاتنين.';

  @override
  String get plateOptional => 'رقم اللوحة (اختياري)';

  @override
  String recordsCount(int count) {
    return '$count سجل';
  }

  @override
  String get reminderOn => 'ذكّرني';

  @override
  String get repeatEvery => 'التكرار';

  @override
  String get retry => 'حاول تاني';

  @override
  String get save => 'حفظ';

  @override
  String get searchCenters => 'ابحث بالاسم أو المنطقة';

  @override
  String get statPlans => 'الخطط';

  @override
  String get statRecords => 'السجلات';

  @override
  String get statTotalCost => 'إجمالي التكلفة';

  @override
  String get statusLate => 'متأخر';

  @override
  String get statusOk => 'سليم';

  @override
  String get statusSoon => 'قريب';

  @override
  String get statusSummary => 'الحالة';

  @override
  String get switchVehicle => 'تبديل المركبة';

  @override
  String get syncNow => 'زامن دلوقتي';

  @override
  String get syncing => 'بنزامن...';

  @override
  String get templatesApplied => 'اتضافت الخطط';

  @override
  String get thisMonthCost => 'تكلفة الشهر ده';

  @override
  String get totalCost => 'إجمالي التكلفة';

  @override
  String get upcomingMaintenance => 'الصيانة الجاية';

  @override
  String get update => 'تحديث';

  @override
  String get updateOdometer => 'تحديث العداد';

  @override
  String get vehicle => 'المركبة';

  @override
  String get vehicleCar => 'عربية';

  @override
  String get vehicleDetails => 'تفاصيل المركبة';

  @override
  String get vehicleMotorcycle => 'موتوسيكل';

  @override
  String get year => 'سنة الصنع';
}
