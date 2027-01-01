import 'package:flutter/foundation.dart';

/// Top-level bottom navigation tabs.
enum AppNavTab {
  home,
  categories,
  marketplace,
  booking,
  profile,
}

/// MVVM ViewModel managing the active bottom navigation tab.
class MainShellViewModel extends ChangeNotifier {
  AppNavTab _currentTab = AppNavTab.home;

  AppNavTab get currentTab => _currentTab;
  int get currentIndex => _currentTab.index;

  void selectTab(AppNavTab tab) {
    if (_currentTab == tab) return;
    _currentTab = tab;
    notifyListeners();
  }

  void selectIndex(int index) {
    if (index < 0 || index >= AppNavTab.values.length) return;
    selectTab(AppNavTab.values[index]);
  }
}
