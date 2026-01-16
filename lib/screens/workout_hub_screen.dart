import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:google_fonts/google_fonts.dart";
import "package:project1/resources/custom_color.dart";
import "package:project1/utils/helpers.dart";
import "package:project1/resources/workout.dart";
import "dart:convert";
import "package:project1/utils/navigation_controller.dart";
import "package:project1/utils/workout_controller.dart";

class WorkoutHubScreen extends StatelessWidget {
  final WorkoutController workoutController = Get.find<WorkoutController>();
  final NavigationController navigationController =
      Get.find<NavigationController>();

  void _openWorkout(BuildContext context, bool continueWorkout) {
    if (!continueWorkout) {
      if (workoutController.workoutActive.value) {
        showDialog(
          context: context,
          builder:
              (_) => AlertDialog(
                title: Text(
                  "You have an active workout.",
                  style: GoogleFonts.robotoMono(
                    color: CustomColor.white(),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                content: Text(
                  "Would you like to discard the current workout and start a new one?",
                  style: GoogleFonts.robotoMono(
                    color: CustomColor.white(),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                backgroundColor: CustomColor.black(),

                actions: [
                  TextButton(
                    onPressed: () {
                      navigationController.changeScreen(3);
                      workoutController.resetWorkout(false);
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
      } else {
        workoutController.startWorkout();
        navigationController.changeScreen(3);
      }
    } else {
      navigationController.changeScreen(3);
    }
  }

  @override
  Widget build(BuildContext context) {
    final helpers = Helpers(context);

    return Stack(
      children: [
        ListView(
          physics: ClampingScrollPhysics(),
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 40, bottom: 20, left: 30),
              child: Text(
                "Workout",
                style: GoogleFonts.robotoMono(
                  color: CustomColor.black(),
                  fontSize: helpers.scaleByWidth(0.08, 0.06),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 30, bottom: 20, right: 30),
              child: Container(
                alignment: Alignment.center,
                child: ElevatedButton(
                  onPressed: () => _openWorkout(context, false),
                  style: ButtonStyle(
                    overlayColor: WidgetStatePropertyAll(
                      CustomColor.yellow10(),
                    ),
                    backgroundColor: WidgetStatePropertyAll(
                      CustomColor.black(),
                    ),
                  ),
                  child: SizedBox(
                    height: helpers.scaleByHeight(0.05, 0.05),
                    width: helpers.scaleByWidth(0.4, 0.4),
                    child: Center(
                      child: Text(
                        "Start workout",
                        style: GoogleFonts.robotoMono(
                          color: CustomColor.white(),
                          fontSize: helpers.scaleByWidth(0.042, 0.035),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 30, bottom: 10, right: 30),
              child: Text(
                "History",
                style: GoogleFonts.robotoMono(
                  color: CustomColor.black(),
                  fontSize: helpers.scaleByWidth(0.08, 0.06),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 30, bottom: 20, right: 30),
              child: Obx(
                () =>
                    workoutController.hasHistory()
                        ? Padding(
                          padding: EdgeInsets.symmetric(vertical: 20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children:
                                Iterable<int>.generate(
                                      workoutController.workoutCount,
                                    )
                                    .map((i) {
                                      final workoutData = workoutController
                                          .getWorkoutByIndex(i);
                                      final workoutDecoded = jsonDecode(
                                        workoutData,
                                      );
                                      final workout = Workout.fromJson(
                                        workoutDecoded,
                                      );

                                      final bodyTextStyle =
                                          GoogleFonts.robotoMono(
                                            color: CustomColor.white(),
                                            fontSize: helpers.scaleByWidth(
                                              0.042,
                                              0.035,
                                            ),
                                            fontWeight: FontWeight.bold,
                                          );

                                      final titleTextStyle =
                                          GoogleFonts.robotoMono(
                                            color: CustomColor.white(),
                                            fontSize: helpers.scaleByWidth(
                                              0.052,
                                              0.045,
                                            ),
                                            fontWeight: FontWeight.bold,
                                          );

                                      final topTitle = Row(
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.only(
                                              left: 20,
                                              right: 20,
                                              bottom: 10,
                                            ),
                                            child: Text(
                                              workout.getFormattedDate(),
                                              style: GoogleFonts.robotoMono(
                                                color: CustomColor.white(),
                                                fontSize: helpers.scaleByWidth(
                                                  0.035,
                                                  0.03,
                                                ),
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),

                                          Expanded(child: Container()),
                                          Padding(
                                            padding: EdgeInsets.only(
                                              left: 20,
                                              right: 20,
                                              bottom: 10,
                                            ),
                                            child: IconButton(
                                              onPressed:
                                                  () => workoutController
                                                      .deleteWorkout(
                                                        workout.workoutID,
                                                      ),
                                              icon: Icon(
                                                Icons.delete,
                                                color: CustomColor.white(),
                                              ),
                                            ),
                                          ),
                                        ],
                                      );

                                      final squatTexts = [
                                        Padding(
                                          padding: EdgeInsets.only(
                                            left: 20,
                                            right: 20,
                                          ),
                                          child: Align(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              "Squat",
                                              style: titleTextStyle,
                                            ),
                                          ),
                                        ),

                                        ...Iterable<int>.generate(
                                          workout.squatSetCount,
                                        ).map(
                                          (i) => Padding(
                                            padding: EdgeInsets.only(
                                              left: 20,
                                              right: 20,
                                              top: 10,
                                            ),
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                "Set ${i + 1}: ${workout.getSquatSetByIndex(i)}",
                                                style: bodyTextStyle,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ];

                                      final benchTexts = [
                                        Padding(
                                          padding: EdgeInsets.only(
                                            left: 20,
                                            right: 20,
                                            top: 20,
                                          ),
                                          child: Align(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              "Bench press",
                                              style: titleTextStyle,
                                            ),
                                          ),
                                        ),
                                        ...Iterable<int>.generate(
                                          workout.benchPressSetCount,
                                        ).map(
                                          (i) => Padding(
                                            padding: EdgeInsets.only(
                                              left: 20,
                                              right: 20,
                                              top: 10,
                                            ),
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                "Set ${i + 1}: ${workout.getBenchPressSetByIndex(i)}",
                                                style: bodyTextStyle,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ];

                                      final deadliftTexts = [
                                        Padding(
                                          padding: EdgeInsets.only(
                                            left: 20,
                                            top: 20,
                                          ),
                                          child: Align(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              "Deadlift",
                                              style: titleTextStyle,
                                            ),
                                          ),
                                        ),
                                        ...Iterable<int>.generate(
                                          workout.deadliftSetCount,
                                        ).map(
                                          (i) => Padding(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 20,
                                              vertical: 10,
                                            ),
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                "Set ${i + 1}: ${workout.getDeadliftSetByIndex(i)}",
                                                style: bodyTextStyle,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ];

                                      return Padding(
                                        padding: EdgeInsets.only(bottom: 20),
                                        child: Card(
                                          color: CustomColor.black(),
                                          child: Padding(
                                            padding: EdgeInsets.only(
                                              top: 20,
                                              bottom: 20,
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                topTitle,
                                                ...squatTexts,
                                                ...benchTexts,
                                                ...deadliftTexts,
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    })
                                    .toList()
                                    .reversed
                                    .toList(),
                          ),
                        )
                        : Text(
                          "You have no workout history. Complete a workout first.",
                          style: GoogleFonts.robotoMono(
                            color: CustomColor.black(),
                            fontSize: helpers.scaleByWidth(0.042, 0.035),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
              ),
            ),
          ],
        ),

        Positioned(
          bottom: helpers.scaleByHeight(0.01, 0.01),
          left: 0,
          right: 0,
          child: Obx(
            () =>
                workoutController.workoutActive.value
                    ? MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () => _openWorkout(context, true),
                        child: Center(
                          child: Container(
                            height: helpers.scaleByHeight(0.09, 0.09),
                            width: helpers.scaleByWidth(0.8, 0.8),
                            decoration: BoxDecoration(
                              color: CustomColor.black(),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: CustomColor.white(),
                                width: 6,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "Resume workout",
                                style: GoogleFonts.robotoMono(
                                  color: CustomColor.white(),
                                  fontSize: helpers.scaleByWidth(0.042, 0.035),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                    : Container(),
          ),
        ),
      ],
    );
  }
}
