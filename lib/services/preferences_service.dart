import 'package:shared_preferences/shared_preferences.dart';

/// Centralise toute la sauvegarde locale de l'application
/// (favoris, dernière sourate écoutée, préférence de thème).
class PreferencesService {
  PreferencesService._();
  static final PreferencesService instance = PreferencesService._();

  static const _kFavorites = 'favorite_surahs';
  static const _kLastSurah = 'last_surah_number';
  static const _kLastPosition = 'last_position_seconds';
  static const _kDarkMode = 'dark_mode_enabled';

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  // ---------- Favoris ----------
  Set<int> getFavorites() {
    final list = _prefs?.getStringList(_kFavorites) ?? [];
    return list.map((e) => int.parse(e)).toSet();
  }

  Future<void> toggleFavorite(int surahNumber) async {
    final favs = getFavorites();
    if (favs.contains(surahNumber)) {
      favs.remove(surahNumber);
    } else {
      favs.add(surahNumber);
    }
    await _prefs?.setStringList(
      _kFavorites,
      favs.map((e) => e.toString()).toList(),
    );
  }

  bool isFavorite(int surahNumber) => getFavorites().contains(surahNumber);

  // ---------- Dernière sourate écoutée ----------
  Future<void> saveLastSurah(int surahNumber, {int positionSeconds = 0}) async {
    await _prefs?.setInt(_kLastSurah, surahNumber);
    await _prefs?.setInt(_kLastPosition, positionSeconds);
  }

  int? getLastSurah() => _prefs?.getInt(_kLastSurah);
  int getLastPosition() => _prefs?.getInt(_kLastPosition) ?? 0;

  // ---------- Mode sombre ----------
  bool getDarkMode() => _prefs?.getBool(_kDarkMode) ?? false;

  Future<void> setDarkMode(bool value) async {
    await _prefs?.setBool(_kDarkMode, value);
  }
}
