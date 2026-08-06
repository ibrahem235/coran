import 'package:flutter/material.dart';

import 'preferences_service.dart';

/// Gère le choix entre mode clair et mode sombre, avec sauvegarde locale.
class ThemeController extends ChangeNotifier {
  bool _isDark = PreferencesService.instance.getDarkMode();
  bool get isDark => _isDark;

  void toggle(bool value) {
    _isDark = value;
    PreferencesService.instance.setDarkMode(value);
    notifyListeners();
  }
}
