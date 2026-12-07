import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../vehicles/presentation/pages/home_shell_page.dart';
import '../bloc/auth_bloc.dart';
import 'login_page.dart';

/// بيقرر: شاشة تحميل / الرئيسية / تسجيل الدخول حسب حالة AuthBloc.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      buildWhen: (previous, current) =>
          // Loading/Error بيفضلوا على نفس الشاشة (زرار التحميل ورسالة الخطأ).
          current is AuthInitial ||
          current is AuthAuthenticated ||
          current is AuthUnauthenticated,
      builder: (context, state) => switch (state) {
        AuthAuthenticated() => const HomeShellPage(),
        AuthInitial() => const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
        _ => const LoginPage(),
      },
    );
  }
}
