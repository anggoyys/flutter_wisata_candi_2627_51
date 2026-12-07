import 'package:flutter/foundation.dart';

class AuthProvider extends ChangeNotifier {
  bool _isSignedIn = false;
  String _name = '';
  String _username = '';
  String _password = '';

  bool get isSignedIn => _isSignedIn;
  String get name => _name;
  String get username => _username;

  bool signUp(String name, String username, String password) {
    if (name.trim().isEmpty || username.isEmpty || password.isEmpty) {
      return false;
    }

    _name = name.trim();
    _username = username;
    _password = password;
    notifyListeners();
    return true;
  }

  bool signIn(String username, String password) {
    if (_username.isEmpty || username != _username || password != _password) {
      return false;
    }

    _isSignedIn = true;
    notifyListeners();
    return true;
  }

  void signOut() {
    _isSignedIn = false;
    notifyListeners();
  }
}
