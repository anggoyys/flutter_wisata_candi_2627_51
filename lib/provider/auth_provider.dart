import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool _isSignedIn = false;
  String _name = '';
  String _username = '';

  AuthProvider() {
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    _isSignedIn = prefs.getBool('isSignedIn') ?? false;
    _name = prefs.getString('fullname') ?? '';
    _username = prefs.getString('username') ?? '';
    notifyListeners();
  }

  bool get isSignedIn => _isSignedIn;
  String get name => _name;
  String get username => _username;

  bool signUp(String name, String username, String password) {
    if (name.trim().isEmpty || username.isEmpty || password.isEmpty) {
      return false;
    }

    _name = name.trim();
    _username = username;
    notifyListeners();
    return true;
  }

  bool signIn(String name, String username, String password) {
    if (name.isEmpty || username.isEmpty || password.isEmpty) {
      return false;
    }

    _name = name;
    _username = username;
    _isSignedIn = true;
    notifyListeners();
    return true;
  }

  void signOut() {
    _isSignedIn = false;
    notifyListeners();
  }
}
