import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  
  static Future<bool> registerUser(String email, String password) async {
    final users = _prefs.getStringList('users') ?? [];
    
    if (users.any((u) => u.split('|')[0] == email)) {
      return false;
    }
    users.add('$email|$password');
    await _prefs.setStringList('users', users);
    return true;
  }

  static bool verifyUser(String email, String password) {
    final users = _prefs.getStringList('users') ?? [];
    for (var u in users) {
      final parts = u.split('|');
      if (parts.length == 2 && parts[0] == email && parts[1] == password) {
        return true;
      }
    }
    return false;
  }

 
  static bool isLoggedIn() => _prefs.getBool('loggedIn') ?? false;

  static void login(String email) {
    _prefs.setBool('loggedIn', true);
    _prefs.setString('email', email);
  }

  static void logout() => _prefs.clear();

  static String getEmail() => _prefs.getString('email') ?? '';

  static List<String> getSavedJobs() => _prefs.getStringList('savedJobs') ?? [];

  static void saveJob(String id) {
    final jobs = getSavedJobs();
    if (!jobs.contains(id)) {
      jobs.add(id);
      _prefs.setStringList('savedJobs', jobs);
    }
  }
}
