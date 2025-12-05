// language_notifier.dart
import 'package:flutter/material.dart';
import 'package:handy_man/core/base/base_notifier.dart';
import 'package:handy_man/utils/storage/hive_storage.dart';

class LanguageNotifier extends BaseChangeNotifier {
  static const _kLangKey = 'app_language_code';

  Locale _locale = const Locale('en');
  Locale get locale => _locale;

  LanguageNotifier() {
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final code = await HiveStorageService.getLanguageCode(); // add helper below
    if (code != null && code.isNotEmpty) {
      _locale = Locale(code);
    } else {
      _locale = const Locale('en');
    }
    notifyListeners();
  }

  Future<void> setLocale(String languageCode) async {
    if (_locale.languageCode == languageCode) return;
    _locale = Locale(languageCode);
    await HiveStorageService.setLanguageCode(languageCode);
    notifyListeners();
  }

  /// Optional: quick cycler if you want a single-tap toggle
  Future<void> cycleLocale() async {
    const order = ['en', 'ar', 'es'];
    final idx = order.indexOf(_locale.languageCode);
    final next = order[(idx + 1) % order.length];
    await setLocale(next);
  }

  /// Backwards-compat for old call sites
  Future<void> switchLanguage() => cycleLocale();
}