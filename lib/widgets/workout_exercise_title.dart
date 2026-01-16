import "package:flutter/material.dart";
import "package:project1/resources/custom_color.dart";
import "package:project1/utils/helpers.dart";
import "package:google_fonts/google_fonts.dart";

class WorkoutExerciseTitle extends StatelessWidget {
  final double topPadding;
  final double bottomPadding;
  final String exerciseTitle;

  WorkoutExerciseTitle({
    required this.exerciseTitle,
    required this.topPadding,
    required this.bottomPadding,
  });

  @override
  Widget build(BuildContext context) {
    final helpers = Helpers(context);
    return Padding(
      padding: EdgeInsets.only(
        left: 30,
        bottom: bottomPadding,
        right: 30,
        top: topPadding,
      ),
      child: Text(
        exerciseTitle,
        style: GoogleFonts.robotoMono(
          color: CustomColor.black(),
          fontSize: helpers.scaleByWidth(0.08, 0.06),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
