import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit() : super(const Locale('en')) {
    getSavedLanguage(); // جلب اللغة المحفوظة عند التشغيل
  }

  Future<void> getSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final String? cachedLanguageCode = prefs.getString('language_code');

    if (cachedLanguageCode != null) {
      emit(Locale(cachedLanguageCode));
    } else {
      // إذا لم يسبق للمستخدم الاختيار، نطبق منطق لغة الهاتف
      emit(_getInitialLocale());
    }
  }

  Future<void> changeLanguage(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language_code', languageCode); // حفظ الاختيار
    emit(Locale(languageCode));
  }

  static Locale _getInitialLocale() {
    String deviceLanguage = PlatformDispatcher.instance.locale.languageCode;
    return (deviceLanguage == 'ar' || deviceLanguage == 'en')
        ? Locale(deviceLanguage)
        : const Locale('en');
  }
}
