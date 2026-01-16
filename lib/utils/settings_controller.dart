import "package:get/get.dart";
import "package:hive_ce_flutter/hive_flutter.dart";
import "package:project1/utils/workout_controller.dart";

class SettingsController {
  final storage = Hive.box("storage");

  RxString currentWeightUnit;
  RxString currentSquatWeight;
  RxString currentBenchWeight;
  RxString currentDeadliftWeight;
  RxString displayedWeightUnit;

  RxBool editingModeEnabled = false.obs;
  RxBool isSaving = false.obs;
  RxBool formValidity = true.obs;

  SettingsController()
    : currentWeightUnit = "kg".obs,
      displayedWeightUnit = "kg".obs,
      currentSquatWeight = "60".obs,
      currentBenchWeight = "60".obs,
      currentDeadliftWeight = "60".obs {
    currentWeightUnit.value = storage.get("weightUnit") ?? "kg";
    displayedWeightUnit.value = storage.get("displayedUnit") ?? "kg";
    currentSquatWeight.value = storage.get("squatWeight") ?? "60";
    currentBenchWeight.value = storage.get("benchWeight") ?? "60";
    currentDeadliftWeight.value = storage.get("deadliftWeight") ?? "60";
  }

  void changeFormValidity(bool validity) {
    formValidity.value = validity;
  }

  Future<void> saveSettings(Map<String, dynamic> settings) async {
    isSaving.value = true;
    try {
      saveSquatWeight(settings["squat"]);
      saveBenchWeight(settings["benchPress"]);
      saveDeadliftWeight(settings["deadlift"]);
      saveWeightUnit();
      await Future.delayed(Duration(seconds: 1));
    } finally {
      isSaving.value = false;
    }
  }

  void changeWeightUnit(String newUnit) {
    final String oldUnit = displayedWeightUnit.value;
    displayedWeightUnit.value = newUnit;

    if (oldUnit != newUnit) {
      final workoutController = Get.find<WorkoutController>();
      workoutController.convertAllWorkoutWeights(oldUnit, newUnit);
    }
  }

  void saveWeightUnit() {
    currentWeightUnit.value = displayedWeightUnit.value;
    storage.put("weightUnit", currentWeightUnit.value);
    storage.put("displayedUnit", displayedWeightUnit.value);
  }

  void resetWeightUnitDisplay() {
    if (currentWeightUnit.value != displayedWeightUnit.value) {
      changeWeightUnit(currentWeightUnit.value);
    }
  }

  void saveSquatWeight(String newWeight) {
    if (newWeight.isNotEmpty) {
      currentSquatWeight.value = newWeight;
    } else {
      currentSquatWeight.value = currentSquatWeight.value;
    }

    storage.put("squatWeight", currentSquatWeight.value);
  }

  void saveBenchWeight(String newWeight) {
    if (newWeight.isNotEmpty) {
      currentBenchWeight.value = newWeight;
    } else {
      currentBenchWeight.value = currentBenchWeight.value;
    }

    storage.put("benchWeight", currentBenchWeight.value);
  }

  void saveDeadliftWeight(String newWeight) {
    if (newWeight.isNotEmpty) {
      currentDeadliftWeight.value = newWeight;
    } else {
      currentDeadliftWeight.value = currentDeadliftWeight.value;
    }

    storage.put("deadliftWeight", currentDeadliftWeight.value);
  }

  void toggleEditingMode() {
    editingModeEnabled.value = !editingModeEnabled.value;
  }

  List<String> get weightUnitList {
    List<String> units = ["kg", "lbs"];
    units.remove(displayedWeightUnit.value);
    units.insert(0, displayedWeightUnit.value);
    return units;
  }
}
