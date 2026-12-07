import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../constants/app_constants.dart';
import 'app_locales.dart';
import 'settings_store.dart';

/// بيحمل لغة التطبيق الحالية ويحفظها محلياً.
/// مزامنتها مع بروفايل المستخدم بتتم من AuthBloc (UpdateLanguageRequested).
@lazySingleton
class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._store)
      : super(Locale(_store.languageCode ?? AppConstants.defaultLanguageCode));

  final SettingsStore _store;

  Future<void> setLanguage(String code) async {
    if (!AppLocales.isSupported(code) || code == state.languageCode) return;
    await _store.setLanguageCode(code);
    emit(Locale(code));
  }
}
