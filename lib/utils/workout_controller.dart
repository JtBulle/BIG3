import "dart:convert";
import "package:fl_chart/fl_chart.dart";
import "package:flutter/material.dart";
import "package:flutter_form_builder/flutter_form_builder.dart";
import "package:get/get.dart";
import "package:hive_ce_flutter/hive_flutter.dart";
import "package:project1/resources/workout.dart";
import "package:project1/utils/helpers.dart";

class WorkoutController {
  final storage = Hive.box("storage");

  RxList<String> previousWorkouts;
  RxList<Workout> workoutObjects;

  WorkoutController()
    : previousWorkouts = <String>[].obs,
      workoutObjects = <Workout>[].obs {
    previousWorkouts.value = List<String>.from(
      storage.get("previousWorkouts") ?? [],
    );
    workoutObjects.value =
        previousWorkouts
            .map((workout) => Workout.fromJson(jsonDecode(workout)))
            .toList();
  }

  RxList<String> squatWeights = <String>[].obs;
  RxList<String> squatReps = <String>[].obs;

  RxList<String> benchWeights = <String>[].obs;
  RxList<String> benchReps = <String>[].obs;

  RxList<String> deadliftWeights = <String>[].obs;
  RxList<String> deadliftReps = <String>[].obs;

  RxBool workoutActive = false.obs;

  RxInt squatSetCount = 0.obs;
  RxInt benchSetCount = 0.obs;
  RxInt deadliftSetCount = 0.obs;

  Rx<int?> selectedSquatSpot = Rx<int?>(null);
  Rx<int?> selectedBenchSpot = Rx<int?>(null);
  Rx<int?> selectedDeadliftSpot = Rx<int?>(null);

  void selectSquatSpot(int index) {
    selectedSquatSpot.value = index;
  }

  void deselectSquatSpot() {
    selectedSquatSpot.value = null;
  }

  void selectBenchSpot(int index) {
    selectedBenchSpot.value = index;
  }

  void deselectBenchSpot() {
    selectedBenchSpot.value = null;
  }

  void selectDeadliftSpot(int index) {
    selectedDeadliftSpot.value = index;
  }

  void deselectDeadliftSpot() {
    selectedDeadliftSpot.value = null;
  }

  void resetSelectedSpots() {
    deselectSquatSpot();
    deselectBenchSpot();
    deselectDeadliftSpot();
  }

  void deleteWorkout(String workoutID) {
    previousWorkouts.removeWhere((workout) => workout.contains(workoutID));
    workoutObjects.removeWhere((workout) => workout.workoutID == workoutID);
    storage.put("previousWorkouts", previousWorkouts);
  }

  List<FlSpot> getSquatData() {
    return workoutObjects.asMap().entries.map((data) {
      final index = data.key;
      final workout = data.value;
      final squatOneRepMax = workout.squatOneRepMax;
      return FlSpot(index.toDouble(), squatOneRepMax.toDouble());
    }).toList();
  }

  List<FlSpot> getBenchData() {
    return workoutObjects.asMap().entries.map((data) {
      final index = data.key;
      final workout = data.value;
      final benchOneRepMax = workout.benchPressOneRepMax;
      return FlSpot(index.toDouble(), benchOneRepMax.toDouble());
    }).toList();
  }

  List<FlSpot> getDeadliftData() {
    return workoutObjects.asMap().entries.map((data) {
      final index = data.key;
      final workout = data.value;
      final deadliftOneRepMax = workout.deadliftOneRepMax;
      return FlSpot(index.toDouble(), deadliftOneRepMax.toDouble());
    }).toList();
  }

  int getSquatMax() {
    int max = 0;
    for (var workout in workoutObjects) {
      if (workout.squatOneRepMax > max) {
        max = workout.squatOneRepMax;
      }
    }
    return max;
  }

  int getSquatMin() {
    int min = 0;
    for (var workout in workoutObjects) {
      if (workout.squatOneRepMax < min || min == 0) {
        min = workout.squatOneRepMax;
      }
    }

    return min;
  }

  int getBenchMax() {
    int max = 0;
    for (var workout in workoutObjects) {
      if (workout.benchPressOneRepMax > max) {
        max = workout.benchPressOneRepMax;
      }
    }
    return max;
  }

  int getBenchMin() {
    int min = 0;
    for (var workout in workoutObjects) {
      if (workout.benchPressOneRepMax < min || min == 0) {
        min = workout.benchPressOneRepMax;
      }
    }

    return min;
  }

  int getDeadliftMax() {
    int max = 0;
    for (var workout in workoutObjects) {
      if (workout.deadliftOneRepMax > max) {
        max = workout.deadliftOneRepMax;
      }
    }
    return max;
  }

  int getDeadliftMin() {
    int min = 0;
    for (var workout in workoutObjects) {
      if (workout.deadliftOneRepMax < min || min == 0) {
        min = workout.deadliftOneRepMax;
      }
    }

    return min;
  }

  void resetWorkout(bool endWorkout) {
    if (endWorkout) {
      workoutActive.value = false;
    }

    squatSetCount.value = 0;
    benchSetCount.value = 0;
    deadliftSetCount.value = 0;

    squatWeights.clear();
    squatReps.clear();
    benchWeights.clear();
    benchReps.clear();
    deadliftWeights.clear();
    deadliftReps.clear();
  }

  bool get isEmpty =>
      squatSetCount.value == 0 ||
      benchSetCount.value == 0 ||
      deadliftSetCount.value == 0;

  void saveWorkout(String workout) {
    previousWorkouts.add(workout);
    workoutObjects.add(Workout.fromJson(jsonDecode(workout)));
    storage.put("previousWorkouts", previousWorkouts);
  }

  int get workoutCount => previousWorkouts.length;

  String getWorkoutByIndex(int index) {
    return previousWorkouts[index];
  }

  void startWorkout() {
    workoutActive.value = true;
  }

  bool hasHistory() {
    return previousWorkouts.isNotEmpty;
  }

  void incrementSquat() {
    squatSetCount++;
    squatWeights.add("");
    squatReps.add("");
  }

  void incrementBench() {
    benchSetCount++;
    benchWeights.add("");
    benchReps.add("");
  }

  void incrementDeadlift() {
    deadliftSetCount++;
    deadliftWeights.add("");
    deadliftReps.add("");
  }

  void decrementSquat(GlobalKey<FormBuilderState> formKey) {
    formKey.currentState?.patchValue({
      "squatWeight${squatSetCount.value - 1}": "",
    });
    formKey.currentState?.patchValue({
      "squatReps${squatSetCount.value - 1}": "",
    });
    squatSetCount--;
    squatWeights.removeLast();
    squatReps.removeLast();
  }

  void decrementBench(GlobalKey<FormBuilderState> formKey) {
    formKey.currentState?.patchValue({
      "benchWeight${benchSetCount.value - 1}": "",
    });
    formKey.currentState?.patchValue({
      "benchReps${benchSetCount.value - 1}": "",
    });
    benchSetCount--;
    benchWeights.removeLast();
    benchReps.removeLast();
  }

  void decrementDeadlift(GlobalKey<FormBuilderState> formKey) {
    formKey.currentState?.patchValue({
      "deadliftWeight${deadliftSetCount.value - 1}": "",
    });
    formKey.currentState?.patchValue({
      "deadliftReps${deadliftSetCount.value - 1}": "",
    });
    deadliftSetCount--;
    deadliftWeights.removeLast();
    deadliftReps.removeLast();
  }

  void changeSquatWeightByIndex(int index, String weight) {
    squatWeights[index] = weight;
  }

  void changeSquatRepsByIndex(int index, String reps) {
    squatReps[index] = reps;
  }

  void changeBenchWeightByIndex(int index, String weight) {
    benchWeights[index] = weight;
  }

  void changeBenchRepsByIndex(int index, String reps) {
    benchReps[index] = reps;
  }

  void changeDeadliftWeightByIndex(int index, String weight) {
    deadliftWeights[index] = weight;
  }

  void changeDeadliftRepsByIndex(int index, String reps) {
    deadliftReps[index] = reps;
  }

  void convertAllWorkoutWeights(String fromUnit, String toUnit) {
    if (fromUnit == toUnit) return;

    for (int i = 0; i < previousWorkouts.length; i++) {
      final workout = workoutObjects[i];

      for (int j = 0; j < workout.squatWeights.length; j++) {
        workout.squatWeights[j] = _convertWeight(
          workout.squatWeights[j],
          fromUnit,
          toUnit,
        );
      }

      for (int j = 0; j < workout.benchPressWeights.length; j++) {
        workout.benchPressWeights[j] = _convertWeight(
          workout.benchPressWeights[j],
          fromUnit,
          toUnit,
        );
      }

      for (int j = 0; j < workout.deadliftWeights.length; j++) {
        workout.deadliftWeights[j] = _convertWeight(
          workout.deadliftWeights[j],
          fromUnit,
          toUnit,
        );
      }

      previousWorkouts[i] = jsonEncode(workout.toJson());
    }

    for (int i = 0; i < squatWeights.length; i++) {
      squatWeights[i] = _convertWeight(squatWeights[i], fromUnit, toUnit);
    }

    for (int i = 0; i < benchWeights.length; i++) {
      benchWeights[i] = _convertWeight(benchWeights[i], fromUnit, toUnit);
    }

    for (int i = 0; i < deadliftWeights.length; i++) {
      deadliftWeights[i] = _convertWeight(deadliftWeights[i], fromUnit, toUnit);
    }

    storage.put("previousWorkouts", previousWorkouts);
  }

  String _convertWeight(String weight, String fromUnit, String toUnit) {
    if (weight.isEmpty) return weight;

    if (fromUnit == "kg" && toUnit == "lbs") {
      return Helpers.convertKgToLbs(weight);
    } else if (fromUnit == "lbs" && toUnit == "kg") {
      return Helpers.convertLbsToKg(weight);
    }

    return weight;
  }
}
