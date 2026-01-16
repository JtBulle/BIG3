import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_form_builder/flutter_form_builder.dart";
import "package:form_builder_validators/form_builder_validators.dart";
import "package:get/get.dart";
import "package:project1/resources/custom_color.dart";
import "package:project1/utils/helpers.dart";
import "package:project1/utils/workout_controller.dart";
import "package:google_fonts/google_fonts.dart";

class ExerciseForm extends StatelessWidget {
  final RxInt exerciseSetCount;
  final String weightKey;
  final String repsKey;
  final String exerciseName;
  final void Function() incrementSet;
  final void Function() decrementSet;

  ExerciseForm({
    required this.exerciseSetCount,
    required this.weightKey,
    required this.repsKey,
    required this.exerciseName,
    required this.incrementSet,
    required this.decrementSet,
  });

  final WorkoutController workoutController = Get.find<WorkoutController>();

  @override
  Widget build(BuildContext context) {
    final helpers = Helpers(context);

    final textStyle = GoogleFonts.robotoMono(
      color: CustomColor.black(),
      fontSize: helpers.scaleByWidth(0.042, 0.035),
      fontWeight: FontWeight.bold,
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 20, left: 10, right: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Obx(
            () => SizedBox(
              width: helpers.scaleByWidth(0.7, 0.7),
              child: Column(
                children: [
                  if (exerciseSetCount.value > 0) ...[
                    Row(
                      children: [
                        SizedBox(
                          width: helpers.scaleByWidth(0.1, 0.1),
                          child: Align(
                            alignment: Alignment.center,
                            child: Text("Set", style: textStyle),
                          ),
                        ),

                        SizedBox(
                          width: helpers.scaleByWidth(0.3, 0.3),
                          child: Padding(
                            padding: EdgeInsets.only(left: 20, right: 20),
                            child: Align(
                              alignment: Alignment.center,
                              child: Text("Weight", style: textStyle),
                            ),
                          ),
                        ),

                        SizedBox(
                          width: helpers.scaleByWidth(0.3, 0.3),
                          child: Padding(
                            padding: EdgeInsets.only(left: 20, right: 20),
                            child: Align(
                              alignment: Alignment.center,
                              child: Text("Reps", style: textStyle),
                            ),
                          ),
                        ),
                      ],
                    ),

                    ...Iterable<int>.generate(exerciseSetCount.value).map(
                      (i) => Row(
                        children: [
                          SizedBox(
                            width: helpers.scaleByWidth(0.1, 0.1),
                            child: Align(
                              alignment: Alignment.center,
                              child: Text("${i + 1}", style: textStyle),
                            ),
                          ),

                          SizedBox(
                            width: helpers.scaleByWidth(0.3, 0.3),
                            child: Padding(
                              padding: EdgeInsets.only(left: 20, right: 20),
                              child: FormBuilderTextField(
                                name: "$weightKey$i",
                                initialValue:
                                    exerciseName == "squat"
                                        ? workoutController.squatWeights[i]
                                        : exerciseName == "bench"
                                        ? workoutController.benchWeights[i]
                                        : workoutController.deadliftWeights[i],
                                onChanged: (value) {
                                  exerciseName == "squat"
                                      ? workoutController
                                          .changeSquatWeightByIndex(
                                            i,
                                            value ?? "",
                                          )
                                      : exerciseName == "bench"
                                      ? workoutController
                                          .changeBenchWeightByIndex(
                                            i,
                                            value ?? "",
                                          )
                                      : workoutController
                                          .changeDeadliftWeightByIndex(
                                            i,
                                            value ?? "",
                                          );
                                },
                                textAlign: TextAlign.center,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(4),
                                ],
                                validator: FormBuilderValidators.required(
                                  errorText: "",
                                ),
                                decoration: InputDecoration(
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: CustomColor.black(),
                                      width: 1.2,
                                    ),
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: CustomColor.black(),
                                      width: 1.2,
                                    ),
                                  ),
                                  errorBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: CustomColor.darkRed(),
                                      width: 1.2,
                                    ),
                                  ),
                                  focusedErrorBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: CustomColor.darkRed(),
                                      width: 1.2,
                                    ),
                                  ),
                                ),
                                style: textStyle,
                              ),
                            ),
                          ),

                          SizedBox(
                            width: helpers.scaleByWidth(0.3, 0.3),
                            child: Padding(
                              padding: EdgeInsets.only(left: 20, right: 20),
                              child: FormBuilderTextField(
                                name: "$repsKey$i",
                                initialValue:
                                    exerciseName == "squat"
                                        ? workoutController.squatReps[i]
                                        : exerciseName == "bench"
                                        ? workoutController.benchReps[i]
                                        : workoutController.deadliftReps[i],
                                onChanged: (value) {
                                  exerciseName == "squat"
                                      ? workoutController
                                          .changeSquatRepsByIndex(
                                            i,
                                            value ?? "",
                                          )
                                      : exerciseName == "bench"
                                      ? workoutController
                                          .changeBenchRepsByIndex(
                                            i,
                                            value ?? "",
                                          )
                                      : workoutController
                                          .changeDeadliftRepsByIndex(
                                            i,
                                            value ?? "",
                                          );
                                },
                                textAlign: TextAlign.center,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(4),
                                ],
                                validator: FormBuilderValidators.required(
                                  errorText: "",
                                ),
                                decoration: InputDecoration(
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: CustomColor.black(),
                                      width: 1.2,
                                    ),
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: CustomColor.black(),
                                      width: 1.2,
                                    ),
                                  ),
                                  errorBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: CustomColor.darkRed(),
                                      width: 1.2,
                                    ),
                                  ),
                                  focusedErrorBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: CustomColor.darkRed(),
                                      width: 1.2,
                                    ),
                                  ),
                                ),
                                style: textStyle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ] else
                    Text("Empty", style: textStyle),
                ],
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.only(top: 20),
            child: SizedBox(
              width: helpers.scaleByWidth(1, 1),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    child: ElevatedButton(
                      onPressed: incrementSet,
                      style: ButtonStyle(
                        overlayColor: WidgetStatePropertyAll(
                          CustomColor.yellow10(),
                        ),
                        backgroundColor: WidgetStatePropertyAll(
                          CustomColor.black(),
                        ),
                      ),
                      child: SizedBox(
                        height: helpers.scaleByHeight(0.03, 0.03),
                        width: helpers.scaleByWidth(0.075, 0.075),
                        child: Center(
                          child: Icon(
                            Icons.add,
                            color: CustomColor.white(),
                            size: helpers.scaleByHeight(0.025, 0.025),
                          ),
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    child: Obx(
                      () => ElevatedButton(
                        onPressed:
                            exerciseSetCount.value > 0 ? decrementSet : null,
                        style: ButtonStyle(
                          overlayColor:
                              exerciseSetCount.value > 0
                                  ? WidgetStatePropertyAll(
                                    CustomColor.yellow10(),
                                  )
                                  : WidgetStatePropertyAll(Colors.transparent),
                          backgroundColor: WidgetStatePropertyAll(
                            CustomColor.black(),
                          ),
                        ),
                        child: SizedBox(
                          height: helpers.scaleByHeight(0.03, 0.03),
                          width: helpers.scaleByWidth(0.075, 0.075),
                          child: Center(
                            child: Icon(
                              Icons.remove,
                              color: CustomColor.white(),
                              size: helpers.scaleByHeight(0.025, 0.025),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
