import 'package:ala_elmiaad_app/features/auth/presentaion/bloc/auth_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalMaterialLocalizations;

import 'core/di/injection.dart';
import 'core/locale/app_locales.dart';
import 'core/locale/locale_cubit.dart';
import 'core/router/app_navigator.dart';
import 'core/router/app_router.dart';
import 'core/router/routes.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/auth_scope.dart';
import 'l10n/app_localizations.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LocaleCubit>(create: (_) => getIt<LocaleCubit>()),
        BlocProvider<AuthBloc>(
          create: (_) => getIt<AuthBloc>()..add(const AuthStarted()),
        ),
      ],
      // لما بروفايل المستخدم يوصل (بعد تسجيل الدخول)، لغته هي اللي تتطبق.
      child: BlocListener<AuthBloc, AuthState>(
        listenWhen: (previous, current) =>
            current is AuthAuthenticated &&
            (previous is! AuthAuthenticated ||
                previous.user.languageCode != current.user.languageCode),
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            context.read<LocaleCubit>().setLanguage(state.user.languageCode);
          }
        },
        child: BlocBuilder<LocaleCubit, Locale>(
          builder: (context, locale) => MaterialApp(
            onGenerateTitle: (context) => AppLocalizations.of(context).appName,
            navigatorKey: appNavigatorKey,
            debugShowCheckedModeBanner: false,
            builder: (context, child) => AuthScope(child: child ?? const SizedBox.shrink()),
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: ThemeMode.system,
            // العربي RTL والإنجليزي LTR بيتحددوا تلقائياً من الـ locale.
            locale: locale,
            supportedLocales: AppLocales.supported,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            initialRoute: Routes.root,
            onGenerateRoute: AppRouter.onGenerateRoute,
          ),
        ),
      ),
    );
  }
}
