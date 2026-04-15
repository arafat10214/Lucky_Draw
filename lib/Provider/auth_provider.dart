import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {

  String? _userEmail;

  bool _isLoggedIn = false;
  bool _isGuest = false;

  double wallet = 125.0; // ✅ FIXED

  /// GETTERS
  bool get isLoggedIn => _isLoggedIn;
  bool get isGuest => _isGuest;

  String get username {
    if (_isGuest) return "Guest";
    return _userEmail ?? "User";
  }

  /// REGISTER
  Future<void> register(String email, String password) async {
    _userEmail = email;
    _isLoggedIn = true;
    _isGuest = false;
    notifyListeners();
  }

  /// LOGIN
  Future<bool> login(String email, String password) async {

    if (_userEmail == null) return false;

    if (_userEmail == email) {
      _isLoggedIn = true;
      _isGuest = false;
      notifyListeners();
      return true;
    }

    return false;
  }

  /// GUEST LOGIN
  Future<void> guestLogin() async {
    _isGuest = true;
    _isLoggedIn = false;
    notifyListeners();
  }

  /// SPLASH CHECK
  Future<void> checkLogin() async {
    await Future.delayed(const Duration(seconds: 2));
  }

  /// ADD MONEY
  void addMoney(double amount) {
    wallet += amount;
    notifyListeners();
  }

  /// LOGOUT
  Future<void> logout() async {
    _isLoggedIn = false;
    _isGuest = false;
    _userEmail = null;
    wallet = 0;
    notifyListeners();
  }
  bool buyTicket(int totalNumbers) {

  double cost = totalNumbers * 5;

  if (wallet >= cost) {
    wallet -= cost;
    notifyListeners();
    return true;
  }

  return false;
}
}