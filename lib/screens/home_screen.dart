import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:project1/utils/settings_controller.dart";
import "package:project1/utils/workout_controller.dart";
import "package:project1/widgets/exercise_chart.dart";
import "package:google_fonts/google_fonts.dart";
import "package:project1/resources/custom_color.dart";
import "package:project1/utils/helpers.dart";

class HomeScreen extends StatelessWidget {
  final WorkoutController workoutController = Get.find<WorkoutController>();
  final SettingsController settingController = Get.find<SettingsController>();

  @override
  Widget build(BuildContext context) {
    final Helpers helpers = Helpers(context);
    final List<Widget> exerciseCharts = [
      ExerciseChart(
        barDataSpots: workoutController.getSquatData(),
        selectedSpot: workoutController.selectedSquatSpot,
        exerciseMax: workoutController.getSquatMax(),
        spotSelectionFunction: workoutController.selectSquatSpot,
        spotDeselectionFunction: workoutController.deselectSquatSpot,
        targetWeight: settingController.currentSquatWeight,
        chartTitle: "Squat one rep max progress",
      ),

      ExerciseChart(
        barDataSpots: workoutController.getBenchData(),
        selectedSpot: workoutController.selectedBenchSpot,
        exerciseMax: workoutController.getBenchMax(),
        spotSelectionFunction: workoutController.selectBenchSpot,
        spotDeselectionFunction: workoutController.deselectBenchSpot,
        targetWeight: settingController.currentBenchWeight,
        chartTitle: "Bench one rep max progress",
      ),

      ExerciseChart(
        barDataSpots: workoutController.getDeadliftData(),
        selectedSpot: workoutController.selectedDeadliftSpot,
        exerciseMax: workoutController.getDeadliftMax(),
        spotSelectionFunction: workoutController.selectDeadliftSpot,
        spotDeselectionFunction: workoutController.deselectDeadliftSpot,
        targetWeight: settingController.currentDeadliftWeight,
        chartTitle: "Deadlift one rep max progress",
      ),

      Container(height: 20),
    ];
    return workoutController.hasHistory()
        ? ListView(physics: ClampingScrollPhysics(), children: exerciseCharts)
        : Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "This is the home screen, which will display statistics based on your completed workouts.\n"
              "The statistics charts will appear once you have completed your first workout.",
              style: GoogleFonts.robotoMono(
                color: CustomColor.black(),
                fontSize: helpers.scaleByWidth(0.042, 0.035),
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.left,
            ),
          ),
        );
  }
}
