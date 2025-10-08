import 'package:flutter/foundation.dart';

class User {
  final String uid;
  final String email;

  User({required this.uid, required this.email});
}

class AuthProvider with ChangeNotifier {
  User? _user;

  User? get user => _user;

  bool get isAuthenticated => _user != null;

  Future<void> login(String email, String password) async {
    // Simulate a network call
    await Future.delayed(const Duration(seconds: 1));
    _user = User(uid: '123', email: email);
    notifyListeners();
  }

  Future<void> signUp(String email, String password) async {
    // Simulate a network call
    await Future.delayed(const Duration(seconds: 1));
    _user = User(uid: '123', email: email);
    notifyListeners();
  }

  Future<void> logout() async {
    _user = null;
    notifyListeners();
  }
}
