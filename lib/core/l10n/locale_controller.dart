import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/favorites/application/favorites_controller.dart'
    show sharedPreferencesProvider;

/// The chosen UI language. `null` means "follow the device".
final localeProvider =
    StateNotifierProvider<LocaleController, Locale?>((ref) {
  return LocaleController(ref.watch(sharedPreferencesProvider));
});

class LocaleController extends StateNotifier<Locale?> {
  LocaleController(this._prefs) : super(_read(_prefs));

  final SharedPreferences _prefs;
  static const _key = 'locale';

  static const supported = <Locale>[Locale('en'), Locale('mr')];

  static Locale? _read(SharedPreferences p) {
    final code = p.getString(_key);
    return code == null ? null : Locale(code);
  }

  /// Pass `null` to go back to the device language.
  void setLocale(Locale? locale) {
    state = locale;
    if (locale == null) {
      _prefs.remove(_key);
    } else {
      _prefs.setString(_key, locale.languageCode);
    }
  }
}
