import "package:flutter/material.dart";
import "package:project1/resources/custom_color.dart";
import "package:project1/utils/helpers.dart";
import "package:google_fonts/google_fonts.dart";

class BottomBarIcon extends StatelessWidget {
  final void Function() onPressed;
  final IconData iconData;
  final String text;
  final bool selected;

  const BottomBarIcon(this.onPressed, this.iconData, this.text, this.selected);

  @override
  Widget build(BuildContext context) {
    final helpers = Helpers(context);
    return Expanded(
      child: TextButton(
        onPressed: onPressed,
        style: ButtonStyle(
          overlayColor: WidgetStatePropertyAll(CustomColor.yellow10()),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              size: helpers.scaleByHeight(0.025, 0.03),
              iconData,
              color: selected ? CustomColor.yellow() : CustomColor.white(),
            ),
            Text(
              text,
              style: GoogleFonts.robotoMono(
                color: selected ? CustomColor.yellow() : CustomColor.white(),
                fontSize: helpers.scaleByHeight(0.017, 0.017),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
