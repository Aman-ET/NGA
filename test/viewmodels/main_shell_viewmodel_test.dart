import 'package:flutter_test/flutter_test.dart';
import 'package:nga/viewmodels/main_shell_viewmodel.dart';

void main() {
  group('MainShellViewModel Tests', () {
    test('Starts on Home tab and switches tabs with notify guard', () {
      final vm = MainShellViewModel();
      int notifyCount = 0;
      vm.addListener(() => notifyCount++);

      expect(vm.currentTab, AppNavTab.home);
      expect(vm.currentIndex, 0);

      // Selecting the active tab should not notify
      vm.selectTab(AppNavTab.home);
      expect(notifyCount, 0);

      vm.selectTab(AppNavTab.marketplace);
      expect(vm.currentTab, AppNavTab.marketplace);
      expect(vm.currentIndex, 2);
      expect(notifyCount, 1);

      vm.selectIndex(4);
      expect(vm.currentTab, AppNavTab.profile);
      expect(notifyCount, 2);

      // Out-of-bounds indices are ignored safely
      vm.selectIndex(-1);
      vm.selectIndex(99);
      expect(vm.currentTab, AppNavTab.profile);
      expect(notifyCount, 2);
    });
  });
}
