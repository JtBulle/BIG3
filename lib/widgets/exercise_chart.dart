import "dart:math";
import "package:fl_chart/fl_chart.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:project1/resources/custom_color.dart";
import "package:project1/utils/helpers.dart";
import "package:project1/utils/settings_controller.dart";
import "package:project1/utils/workout_controller.dart";
import "package:google_fonts/google_fonts.dart";

class ExerciseChart extends StatelessWidget {
  final List<FlSpot> barDataSpots;
  final Rx<int?> selectedSpot;
  final int exerciseMax;
  final void Function(int) spotSelectionFunction;
  final void Function() spotDeselectionFunction;
  final Rx<String> targetWeight;
  final String chartTitle;

  ExerciseChart({
    required this.barDataSpots,
    required this.selectedSpot,
    required this.exerciseMax,
    required this.spotSelectionFunction,
    required this.spotDeselectionFunction,
    required this.targetWeight,
    required this.chartTitle,
  });

  final WorkoutController workoutController = Get.find<WorkoutController>();
  final SettingsController settingController = Get.find<SettingsController>();

  double _calculateReservedSize(Helpers helpers, double interval) {
    final double size;

    if (interval <= 4) {
      size = 0.03 + (interval * 0.025);
    } else {
      size = 0.03 + (interval * 0.0225);
    }

    return helpers.scaleByWidth(size, size);
  }

  double _calculateMaxY(int oneRepMax) {
    final oneRepMaxLength = oneRepMax.toString().length;
    final twoDigit = oneRepMax / (pow(10, max(0, oneRepMaxLength - 1)));
    final firstDigit = twoDigit.toInt();
    final secondDigit = (twoDigit * 10).toInt() % 10;

    final targetWeightValue = targetWeight.value;
    final targetWeightLength = targetWeightValue.length;
    final twoDigitTargetValue =
        int.parse(targetWeightValue) /
        (pow(10, max(0, targetWeightLength - 1)));
    final firstDigitTarget = twoDigitTargetValue.toInt();
    final secondDigitTarget = (twoDigitTargetValue * 10).toInt() % 10;

    double oneRepMaxY;
    double targetMaxY;

    if (secondDigit <= 4) {
      oneRepMaxY =
          ((firstDigit + 1) * pow(10, max(0, oneRepMaxLength - 1))).toDouble();
    } else {
      oneRepMaxY =
          ((firstDigit + 0.5) * pow(10, max(0, oneRepMaxLength - 1)) +
              10 * pow(10, max(0, oneRepMaxLength - 2)));
    }

    if (secondDigitTarget <= 4) {
      targetMaxY =
          ((firstDigitTarget + 1) * pow(10, max(0, targetWeightLength - 1)))
              .toDouble();
    } else {
      targetMaxY =
          ((firstDigitTarget + 0.5) * pow(10, max(0, targetWeightLength - 1)) +
              10 * pow(10, max(0, targetWeightLength - 2)));
    }

    double maxY = max(oneRepMaxY, targetMaxY);

    return maxY;
  }

  @override
  Widget build(BuildContext context) {
    final helpers = Helpers(context);
    final barData = LineChartBarData(
      show: true,
      spots: barDataSpots,
      color: CustomColor.black(),
      dotData: FlDotData(
        getDotPainter: (p0, p1, p2, p3) {
          final isSelected = selectedSpot.value == p3;
          return FlDotCirclePainter(
            radius: isSelected ? 7.5 : 6,
            color: isSelected ? CustomColor.darkRed() : CustomColor.black(),
          );
        },
      ),
    );

    return Padding(
      padding: EdgeInsets.only(left: 20, right: 20, top: 20),
      child: Container(
        padding: EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          border: Border.all(color: CustomColor.black(), width: 1.5),
        ),
        child: Obx(
          () => Padding(
            padding: EdgeInsets.only(left: 20, right: 20, top: 5),
            child: SizedBox(
              height: helpers.scaleByHeight(0.25, 0.25),
              child: Center(
                child: LineChart(
                  LineChartData(
                    minY: 0,
                    maxY: _calculateMaxY(exerciseMax).toDouble(),
                    minX: barDataSpots.first.x - 0.075,
                    maxX: barDataSpots.last.x + 0.075,
                    titlesData: FlTitlesData(
                      show: true,
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      topTitles: AxisTitles(
                        axisNameWidget: Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: EdgeInsets.only(left: 5, bottom: 5),
                            child: Text(
                              chartTitle,
                              style: GoogleFonts.robotoMono(
                                color: CustomColor.black(),
                                fontSize: helpers.scaleByHeight(0.025, 0.025),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        axisNameSize: helpers.scaleByHeight(0.04, 0.04),
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: _calculateReservedSize(
                            helpers,
                            _calculateMaxY(
                              exerciseMax,
                            ).toInt().toString().length.toDouble(),
                          ),
                          getTitlesWidget: (value, meta) {
                            if (value % 1 != 0) {
                              return const SizedBox.shrink();
                            }

                            final interval = meta.appliedInterval;

                            if (value > 0 && value % interval != 0) {
                              return const SizedBox.shrink();
                            }

                            final style = GoogleFonts.robotoMono(
                              color: CustomColor.black(),
                              fontSize: helpers.scaleByWidth(0.03, 0.03),
                              fontWeight: FontWeight.bold,
                            );

                            return Container(
                              margin: EdgeInsets.only(left: 10),
                              child: Text(
                                value.toInt().toString(),
                                style: style,
                                textAlign: TextAlign.left,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    gridData: FlGridData(show: false),
                    borderData: FlBorderData(
                      border: Border.all(
                        color: CustomColor.black(),
                        width: 1.5,
                      ),
                    ),
                    lineTouchData: LineTouchData(
                      enabled: true,
                      handleBuiltInTouches: false,
                      touchSpotThreshold: 6,
                      touchTooltipData: LineTouchTooltipData(
                        tooltipPadding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        getTooltipColor: (touchedSpot) => CustomColor.black(),
                        getTooltipItems: (touchedSpots) {
                          return touchedSpots.map((spot) {
                            if (selectedSpot.value == spot.spotIndex) {
                              return LineTooltipItem(
                                spot.y.toStringAsFixed(0),
                                GoogleFonts.robotoMono(
                                  color: CustomColor.white(),
                                  fontSize: helpers.scaleByWidth(0.03, 0.03),
                                  fontWeight: FontWeight.bold,
                                ),
                              );
                            } else {
                              return null;
                            }
                          }).toList();
                        },
                      ),
                      touchCallback: (
                        FlTouchEvent event,
                        LineTouchResponse? lineTouch,
                      ) {
                        if (lineTouch?.lineBarSpots != null &&
                            lineTouch!.lineBarSpots!.isNotEmpty) {
                          spotSelectionFunction(
                            lineTouch.lineBarSpots!.first.spotIndex,
                          );
                        } else {
                          spotDeselectionFunction();
                        }
                      },
                    ),
                    showingTooltipIndicators:
                        selectedSpot.value != null
                            ? [
                              ShowingTooltipIndicators([
                                LineBarSpot(
                                  barData,
                                  selectedSpot.value!,
                                  barData.spots[selectedSpot.value!],
                                ),
                              ]),
                            ]
                            : [],
                    extraLinesData: ExtraLinesData(
                      horizontalLines: [
                        HorizontalLine(
                          y: double.parse(targetWeight.value),
                          dashArray: [15, 15],
                          strokeWidth: 1,
                          color: CustomColor.black(),
                        ),
                      ],
                    ),
                    lineBarsData: [barData],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
