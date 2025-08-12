import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefUtils {
  static Future<SharedPreferences> get _instance async => _prefsInstance ??= await SharedPreferences.getInstance();
  static SharedPreferences? _prefsInstance;

  static Future<SharedPreferences> init() async {
    _prefsInstance = await _instance;
    return _prefsInstance!;
  }

  //newly added
  static bool getIsUserFirstTimeOnHome() {
    return _prefsInstance?.getBool("IsUserFirstTimeOnHome") ?? true;
  }

  static Future<bool> setIsUserFirstTimeOnHome(bool value) async {
    var prefs = await _instance;
    return prefs.setBool("IsUserFirstTimeOnHome", value);
  }
}