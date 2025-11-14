import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  bool _isAuthenticated = false;
  bool _rememberMe = false;
  bool _hasPIN = false;
  String _teacherId = '';
  String _teacherName = '';
  String _pin = '';
  
  bool get isAuthenticated => _isAuthenticated;
  bool get rememberMe => _rememberMe;
  bool get hasPIN => _hasPIN;
  String get teacherId => _teacherId;
  String get teacherName => _teacherName;
  
  // Mock login
  Future<bool> login(String teacherId, String password, bool rememberMe) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate API call
    
    // Mock validation
    if (teacherId.isNotEmpty && password.isNotEmpty) {
      _isAuthenticated = true;
      _rememberMe = rememberMe;
      _teacherId = teacherId;
      _teacherName = 'Prof. ${teacherId.toUpperCase()}';
      notifyListeners();
      return true;
    }
    return false;
  }
  
  // Set PIN
  void setPIN(String pin) {
    _pin = pin;
    _hasPIN = true;
    notifyListeners();
  }
  
  // Verify PIN
  Future<bool> verifyPIN(String pin) async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (pin == _pin) {
      _isAuthenticated = true;
      notifyListeners();
      return true;
    }
    return false;
  }
  
  // Check if PIN exists
  bool checkPINExists() {
    return _hasPIN && _rememberMe;
  }
  
  // Logout
  void logout() {
    _isAuthenticated = false;
    notifyListeners();
  }
  
  // Reset PIN
  void resetPIN() {
    _pin = '';
    _hasPIN = false;
    _rememberMe = false;
    notifyListeners();
  }
}
