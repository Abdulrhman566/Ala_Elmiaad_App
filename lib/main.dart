import 'package:firebase_core/firebase_core.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/di/injection.dart';
import 'features/reminders/domain/services/reminder_notifier.dart';
import 'core/storage/hive_initializer.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await initHive(); // لازم قبل DI لأن الـ data sources بتقرأ من الصناديق
  await initializeDateFormatting('ar');
  await initializeDateFormatting('en');
  configureDependencies();
  await getIt<ReminderNotifier>().init();
  runApp(const App());
}
