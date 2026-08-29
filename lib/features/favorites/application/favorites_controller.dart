import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provided at app start in main() with the real instance.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPreferencesProvider must be overridden'),
);

/// Favourited aarti ids, persisted locally. Cloud sync arrives with accounts
/// in a later phase.
class FavoritesController extends StateNotifier<Set<String>> {
  FavoritesController(this._prefs) : super(_read(_prefs));

  static const _key = 'favorite_aarti_ids';
  final SharedPreferences _prefs;

  static Set<String> _read(SharedPreferences prefs) {
    return (prefs.getStringList(_key) ?? const <String>[]).toSet();
  }

  bool isFavorite(String id) => state.contains(id);

  Future<void> toggle(String id) async {
    final next = Set<String>.of(state);
    if (!next.add(id)) next.remove(id);
    state = next;
    await _prefs.setStringList(_key, next.toList(growable: false));
  }
}

final favoritesProvider =
    StateNotifierProvider<FavoritesController, Set<String>>(
  (ref) => FavoritesController(ref.watch(sharedPreferencesProvider)),
);
