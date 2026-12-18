import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// المفضلة وحجم الخط، بيتحفظوا على التليفون.
class AppState extends ChangeNotifier {
  static const _favKey = 'favourites';
  static const _fontKey = 'font_scale';

  Set<String> favourites = <String>{};
  double fontScale = 1.0;

  SharedPreferences? _prefs;

  Future<void> load() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      favourites = (_prefs?.getStringList(_favKey) ?? const []).toSet();
      fontScale = _prefs?.getDouble(_fontKey) ?? 1.0;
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
}
