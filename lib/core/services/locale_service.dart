import 'package:shared_preferences/shared_preferences.dart';

class LocaleService {
  static const key = "lang";

  Future<void> saveLanguage(String code) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, code);
  }

  Future<String?> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }
}