import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// المفضلة وحجم الخط ووضع الشكل، بيتحفظوا على التليفون.
class AppState extends ChangeNotifier {
  static const _favKey = 'favourites';
  static const _fontKey = 'font_scale';
  static const _themeKey = 'theme_mode';

  Set<String> favourites = <String>{};
  double fontScale = 1.0;
  ThemeMode themeMode = ThemeMode.light;

  SharedPreferences? _prefs;

  Future<void> load() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      favourites = (_prefs?.getStringList(_favKey) ?? const []).toSet();
      fontScale = _prefs?.getDouble(_fontKey) ?? 1.0;
      themeMode = _modeFrom(_prefs?.getString(_themeKey));
    } catch (_) {
      // على الويب التخزين المحلي ممكن يكون مقفول؛ التطبيق يشتغل عادي.
    }
    notifyListeners();
  }

  bool isFavourite(String id) => favourites.contains(id);

  Future<void> toggleFavourite(String id) async {
    if (favourites.contains(id)) {
      favourites.remove(id);
    } else {
      favourites.add(id);
    }
    notifyListeners();
    await _prefs?.setStringList(_favKey, favourites.toList());
  }

  Future<void> setFontScale(double value) async {
    fontScale = value;
    notifyListeners();
    await _prefs?.setDouble(_fontKey, value);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    themeMode = mode;
    notifyListeners();
    await _prefs?.setString(_themeKey, mode.name);
  }

  static ThemeMode _modeFrom(String? value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        // أي قيمة قديمة (منها 'system') بترجع للفاتح.
        return ThemeMode.light;
    }
  }
}
