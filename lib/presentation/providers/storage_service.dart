import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static late final SharedPreferences _prefs;

  // Метод инициализации
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Ключи
  static const _themeKey = 'is_dark_mode';
  static const _langKey = 'app_language';

  // Методы для темы
  static Future<void> saveTheme(bool isDark) async {
    await _prefs.setBool(_themeKey, isDark);
  }

  static bool getTheme() {
    return _prefs.getBool(_themeKey) ?? true;
  }

  // Методы для языка
  static Future<void> saveLanguage(String langCode) async {
    await _prefs.setString(_langKey, langCode);
  }

  static String getLanguage() {
    return _prefs.getString(_langKey) ?? 'uz';
  }
}
