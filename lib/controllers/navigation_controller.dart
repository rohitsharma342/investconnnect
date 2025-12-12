import 'package:flutter/foundation.dart';

class NavigationController extends ChangeNotifier {
  int _currentIndex = 0;
  String _currentScreen = 'Dashboard';

  int get currentIndex => _currentIndex;
  String get currentScreen => _currentScreen;

  void updateIndex(int index) {
    _currentIndex = index;
    switch (index) {
      case 0:
        _currentScreen = 'Dashboard';
        break;
      case 1:
        _currentScreen = 'Messages';
        break;
      case 2:
        _currentScreen = 'Connections';
        break;
      case 3:
        _currentScreen = 'Profile';
        break;
    }
    notifyListeners();
  }

  void navigateToScreen(String screen) {
    _currentScreen = screen;
    notifyListeners();
  }
}