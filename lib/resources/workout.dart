import "package:project1/utils/settings_controller.dart";
import "package:get/get.dart";
import "package:uuid/uuid.dart";

class Workout {
  final List<String> squatWeights = [];
  final List<String> squatReps = [];

  final List<String> benchPressWeights = [];
  final List<String> benchPressReps = [];

  final List<String> deadliftWeights = [];
  final List<String> deadliftReps = [];

  final SettingsController settingController = Get.find<SettingsController>();

  final String workoutID;
  final DateTime date;

  Workout() : workoutID = Uuid().v4(), date = DateTime.now();

  Workout._jsonID(this.workoutID, this.date);

  void addSquatSet(String weight, String reps) {
    squatWeights.add(weight);
    squatReps.add(reps);
  }

  void addBenchPressSet(String weight, String reps) {
    benchPressWeights.add(weight);
    benchPressReps.add(reps);
  }

  void addDeadliftSet(String weight, String reps) {
    deadliftWeights.add(weight);
    deadliftReps.add(reps);
  }

  int get squatSetCount => squatWeights.length;

  int get benchPressSetCount => benchPressWeights.length;

  int get deadliftSetCount => deadliftWeights.length;

  int get squatOneRepMax =>
      calculateOneRepMax(squatSetCount, squatWeights, squatReps);

  int get benchPressOneRepMax =>
      calculateOneRepMax(benchPressSetCount, benchPressWeights, benchPressReps);

  int get deadliftOneRepMax =>
      calculateOneRepMax(deadliftSetCount, deadliftWeights, deadliftReps);

  String getFormattedDate() {
    final List<String> days = [
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday",
      "Sunday",
    ];

    final List<String> months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December",
    ];

    final String day = days[date.weekday - 1];
    final String month = months[date.month - 1];
    final int dayNumber = date.day;
    final int year = date.year;
    final String time =
        "${date.hour.toString().padLeft(2, "0")}:${date.minute.toString().padLeft(2, "0")}";

    return "Workout on $day\n$month $dayNumber, $year at $time";
  }

  int calculateOneRepMax(
    int setCount,
    List<String> weights,
    List<String> repsList,
  ) {
    int maxOneRepMax = 0;
    for (int i = 0; i < setCount; i++) {
      final weight = int.parse(weights[i]);
      final reps = int.parse(repsList[i]);
      final oneRepMax = reps == 1 ? weight : (weight * (1 + reps / 30)).round();
      if (oneRepMax > maxOneRepMax) {
        maxOneRepMax = oneRepMax;
      }
    }
    return maxOneRepMax;
  }

  String getSquatSetByIndex(int index) {
    final reps = squatReps[index];
    final weight = squatWeights[index];
    final unit = settingController.currentWeightUnit;

    final repsSpaces = 4 - reps.length;
    final weightSpaces = 4 - weight.length;

    return "$reps${" " * repsSpaces} x $weight${" " * weightSpaces} $unit";
  }

  String getBenchPressSetByIndex(int index) {
    final reps = benchPressReps[index];
    final weight = benchPressWeights[index];
    final unit = settingController.currentWeightUnit;

    final repsSpaces = 4 - reps.length;
    final weightSpaces = 4 - weight.length;

    return "$reps${" " * repsSpaces} x $weight${" " * weightSpaces} $unit";
  }

  String getDeadliftSetByIndex(int index) {
    final reps = deadliftReps[index];
    final weight = deadliftWeights[index];
    final unit = settingController.currentWeightUnit;

    final repsSpaces = 4 - reps.length;
    final weightSpaces = 4 - weight.length;

    return "$reps${" " * repsSpaces} x $weight${" " * weightSpaces} $unit";
  }

  Map toJson() => {
    "squatWeights": squatWeights,
    "squatReps": squatReps,
    "benchPressWeights": benchPressWeights,
    "benchPressReps": benchPressReps,
    "deadliftWeights": deadliftWeights,
    "deadliftReps": deadliftReps,
    "workoutID": workoutID,
    "date": date.toIso8601String(),
  };

  factory Workout.fromJson(Map json) {
    final Workout workout = Workout._jsonID(
      json["workoutID"],
      DateTime.parse(json["date"]),
    );

    workout.squatWeights.addAll(List<String>.from(json["squatWeights"] ?? []));
    workout.squatReps.addAll(List<String>.from(json["squatReps"] ?? []));
    workout.benchPressWeights.addAll(
      List<String>.from(json["benchPressWeights"] ?? []),
    );
    workout.benchPressReps.addAll(
      List<String>.from(json["benchPressReps"] ?? []),
    );
    workout.deadliftWeights.addAll(
      List<String>.from(json["deadliftWeights"] ?? []),
    );
    workout.deadliftReps.addAll(List<String>.from(json["deadliftReps"] ?? []));

    return workout;
  }
}
