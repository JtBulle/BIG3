import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:project1/resources/custom_color.dart";
import "package:project1/screens/home_screen.dart";
import "package:project1/screens/settings_screen.dart";
import "package:project1/screens/workout_hub_screen.dart";
import "package:project1/utils/helpers.dart";
import "package:project1/utils/navigation_controller.dart";
import "package:project1/widgets/custom_bottom_bar.dart";
import "package:project1/screens/active_workout_screen.dart";
import "package:google_fonts/google_fonts.dart";

class ScreenLayout extends StatelessWidget {
  final NavigationController navigationController =
      Get.find<NavigationController>();

  final List<Widget> pages = [
    SettingsScreen(),
    HomeScreen(),
    WorkoutHubScreen(),
    ActiveWorkoutScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final helpers = Helpers(context);

    return Scaffold(
      body: Center(
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(
                width: 800,
                child: Container(
                  color: CustomColor.black(),
                  height: helpers.scaleByHeight(0.1, 0.08),
                  child: Center(
                    child: Text(
                      "THE BIG THREE",
                      style: GoogleFonts.robotoMono(
                        color: CustomColor.white(),
                        fontSize: helpers.scaleByHeight(0.05, 0.05),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: SizedBox(
                  width: 800,
                  child: Container(
                    color: CustomColor.yellow(),
                    child: Obx(
                      () => pages[navigationController.selectedIndex.value],
                    ),
                  ),
                ),
              ),
              CustomBottomBar(),
            ],
          ),
        ),
      ),
    );
  }
}
