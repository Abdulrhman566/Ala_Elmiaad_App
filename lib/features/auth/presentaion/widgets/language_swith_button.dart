import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/locale/app_locales.dart';
import '../../../../core/locale/locale_cubit.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../bloc/auth_bloc.dart';

/// زر تغيير اللغة: بيحفظ محلياً، ولو المستخدم داخل بيزامن مع بروفايله.
class LanguageSwitchButton extends StatelessWidget {
  const LanguageSwitchButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final current = context.watch<LocaleCubit>().state.languageCode;

    return PopupMenuButton<String>(
      tooltip: l10n.language,
      icon: const Icon(Icons.translate_rounded),
      initialValue: current,
      onSelected: (code) {
        context.read<LocaleCubit>().setLanguage(code);
        final authBloc = context.read<AuthBloc>();
        if (authBloc.state is AuthAuthenticated) {
          authBloc.add(UpdateLanguageRequested(code));
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem<String>(
          value: AppLocales.arabic.languageCode,
          child: Text(l10n.languageArabic),
        ),
        PopupMenuItem<String>(
          value: AppLocales.english.languageCode,
          child: Text(l10n.languageEnglish),
        ),
      ],
    );
  }
}
