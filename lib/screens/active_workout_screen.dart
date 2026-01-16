import "package:flutter/material.dart";
import "package:flutter_form_builder/flutter_form_builder.dart";
import "package:get/get.dart";
import "package:project1/resources/custom_color.dart";
import "package:project1/utils/helpers.dart";
import "package:project1/resources/workout.dart";
import "dart:convert";
import "package:project1/utils/navigation_controller.dart";
import "package:project1/widgets/exercise_form.dart";
import "package:project1/widgets/workout_exercise_title.dart";
import "package:project1/utils/workout_controller.dart";
import "package:google_fonts/google_fonts.dart";

class ActiveWorkoutScreen extends StatelessWidget {
  static final _formKey = GlobalKey<FormBuilderState>();

  final NavigationController navigationController =
      Get.find<NavigationController>();

  final WorkoutController workoutController = Get.find<WorkoutController>();

  void _submit(BuildContext context) {
    if (workoutController.isEmpty) {
      showDialog(
        context: context,
        builder:
            (_) => AlertDialog(
              title: Text(
                "Can't save empty workout.",
                style: GoogleFonts.robotoMono(
                  color: CustomColor.white(),
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: Text(
                "Make sure to add at least one set for each exercise.",
                style: GoogleFonts.robotoMono(
                  color: CustomColor.white(),
                  fontWeight: FontWeight.bold,
                ),
              ),
              backgroundColor: CustomColor.black(),
            ),
        barrierDismissible: true,
      );
      return;
    }

    if (_formKey.currentState!.saveAndValidate()) {
      final Workout workout = Workout();

      for (var i = 0; i < workoutController.squatSetCount.value; i++) {
        workout.addSquatSet(
          _formKey.currentState!.value["squatWeight$i"],
          _formKey.currentState!.value["squatReps$i"],
        );
      }

      for (var i = 0; i < workoutController.benchSetCount.value; i++) {
        workout.addBenchPressSet(
          _formKey.currentState!.value["benchWeight$i"],
          _formKey.currentState!.value["benchReps$i"],
        );
      }

      for (var i = 0; i < workoutController.deadliftSetCount.value; i++) {
        workout.addDeadliftSet(
          _formKey.currentState!.value["deadliftWeight$i"],
          _formKey.currentState!.value["deadliftReps$i"],
        );
      }

      workoutController.saveWorkout(jsonEncode(workout.toJson()));
      workoutController.resetWorkout(true);
      navigationController.selectedIndex(2);
    }
  }

  void _discard(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: Text(
              "Do you wish to discard the current workout?",
              style: GoogleFonts.robotoMono(
                color: CustomColor.white(),
                fontWeight: FontWeight.bold,
              ),
            ),
            backgroundColor: CustomColor.black(),

            actions: [
              TextButton(
                onPressed: () {
                  workoutController.resetWorkout(true);
                  navigationController.selectedIndex(2);
                  Navigator.of(context).pop();
                },
                child: Text(
                  "Yes",
                  style: GoogleFonts.robotoMono(
                    color: CustomColor.white(),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  "No",
                  style: GoogleFonts.robotoMono(
                    color: CustomColor.white(),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
      barrierDismissible: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final helpers = Helpers(context);
    return FormBuilder(
      key: _formKey,
      child: ListView(
        physics: ClampingScrollPhysics(),
        children: [
          Align(
            alignment: Alignment.center,
            child: WorkoutExerciseTitle(
              exerciseTitle: "Current workout",
              topPadding: 20,
              bottomPadding: 0,
            ),
          ),

          WorkoutExerciseTitle(
            exerciseTitle: "Squat",
            topPadding: 20,
            bottomPadding: 20,
          ),

          ExerciseForm(
            exerciseSetCount: workoutController.squatSetCount,
            weightKey: "squatWeight",
            repsKey: "squatReps",
            exerciseName: "squat",
            incrementSet: workoutController.incrementSquat,
            decrementSet: () => workoutController.decrementSquat(_formKey),
          ),

          WorkoutExerciseTitle(
            exerciseTitle: "Bench press",
            topPadding: 20,
            bottomPadding: 20,
          ),

          ExerciseForm(
            exerciseSetCount: workoutController.benchSetCount,
            weightKey: "benchWeight",
            repsKey: "benchReps",
            exerciseName: "bench",
            incrementSet: workoutController.incrementBench,
            decrementSet: () => workoutController.decrementBench(_formKey),
          ),

          WorkoutExerciseTitle(
            exerciseTitle: "Deadlift",
            topPadding: 20,
            bottomPadding: 20,
          ),

          ExerciseForm(
            exerciseSetCount: workoutController.deadliftSetCount,
            weightKey: "deadliftWeight",
            repsKey: "deadliftReps",
            exerciseName: "deadlift",
            incrementSet: workoutController.incrementDeadlift,
            decrementSet: () => workoutController.decrementDeadlift(_formKey),
          ),

          Padding(
            padding: EdgeInsets.only(bottom: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: ElevatedButton(
                    onPressed: () => _submit(context),
                    style: ButtonStyle(
                      overlayColor: WidgetStatePropertyAll(
                        CustomColor.yellow10(),
                      ),
                      backgroundColor: WidgetStatePropertyAll(
                        CustomColor.black(),
                      ),
                    ),
                    child: SizedBox(
                      height: helpers.scaleByHeight(0.04, 0.04),
                      width: helpers.scaleByWidth(0.28, 0.28),
                      child: Text(
                        "Save",
                        style: GoogleFonts.robotoMono(
                          color: CustomColor.white(),
                          fontSize: helpers.scaleByHeight(0.025, 0.025),
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: ElevatedButton(
                    onPressed: () => _discard(context),
                    style: ButtonStyle(
                      overlayColor: WidgetStatePropertyAll(
                        CustomColor.yellow10(),
                      ),
                      backgroundColor: WidgetStatePropertyAll(
                        CustomColor.black(),
                      ),
                    ),
                    child: SizedBox(
                      height: helpers.scaleByHeight(0.04, 0.04),
                      width: helpers.scaleByWidth(0.28, 0.28),
                      child: Text(
                        "Discard",
                        style: GoogleFonts.robotoMono(
                          color: CustomColor.white(),
                          fontSize: helpers.scaleByHeight(0.025, 0.025),
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
