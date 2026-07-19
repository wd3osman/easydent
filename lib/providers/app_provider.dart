import 'package:flutter/material.dart';

class AppProvider extends ChangeNotifier {
  bool isLoggedIn = false;
  bool hasSeenOnboarding = false;
  String? role;

  void setUser({
    required bool loggedIn,
    String? userRole,
  }) {
    isLoggedIn = loggedIn;
    role = userRole;
    notifyListeners();
  }

  void setOnboardingSeen(bool value) {
    hasSeenOnboarding = value;
    notifyListeners();
  }

  void logout() {
    isLoggedIn = false;
    role = null;
    notifyListeners();
  }
}