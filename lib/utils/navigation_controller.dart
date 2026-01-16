import "package:get/get.dart";

class NavigationController {
  var selectedIndex = 1.obs;

  void changeScreen(int index) {
    selectedIndex.value = index;
  }
}
