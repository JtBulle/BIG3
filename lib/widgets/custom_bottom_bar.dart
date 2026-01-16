import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:project1/resources/custom_color.dart";
import "package:project1/utils/helpers.dart";
import "package:project1/utils/navigation_controller.dart";
import "package:project1/utils/settings_controller.dart";
import "package:project1/utils/workout_controller.dart";
import "package:project1/widgets/bottom_bar_icon.dart";

class CustomBottomBar extends StatelessWidget {
  final NavigationController navigationController =
      Get.find<NavigationController>();
  final SettingsController settingController = Get.find<SettingsController>();
  final WorkoutController workoutController = Get.find<WorkoutController>();

  @override
  Widget build(BuildContext context) {
    final helpers = Helpers(context);
    return SizedBox(
      width: 800,
      height: helpers.scaleByHeight(0.1, 0.08),
      child: Container(
        color: CustomColor.black(),
        child: Obx(
          () => Padding(
            padding: EdgeInsets.all(5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                BottomBarIcon(
                  () {
                    navigationController.changeScreen(0);
                    workoutController.resetSelectedSpots();
                    settingController.resetWeightUnitDisplay();
                  },
                  Icons.settings,
                  "Settings",
                  navigationController.selectedIndex.value == 0,
                ),
                BottomBarIcon(
                  () {
                    if (settingController.editingModeEnabled.value) {
                      settingController.toggleEditingMode();
                      settingController.changeFormValidity(true);
                    }
                    navigationController.changeScreen(1);
                    workoutController.resetSelectedSpots();
                    settingController.resetWeightUnitDisplay();
                  },
                  Icons.home,
                  "Home",
                  navigationController.selectedIndex.value == 1,
                ),
                BottomBarIcon(
                  () {
                    if (settingController.editingModeEnabled.value) {
                      settingController.toggleEditingMode();
                      settingController.changeFormValidity(true);
                    }
                    navigationController.changeScreen(2);
                    workoutController.resetSelectedSpots();
                    settingController.resetWeightUnitDisplay();
                  },
                  Icons.fitness_center,
                  "Workout",
                  [2, 3].contains(navigationController.selectedIndex.value),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
