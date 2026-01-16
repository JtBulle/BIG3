import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:project1/resources/custom_color.dart";
import "package:project1/utils/settings_controller.dart";
import "package:project1/utils/helpers.dart";
import "package:google_fonts/google_fonts.dart";

class ButtonsSection extends StatelessWidget {
  final SettingsController settingController;
  final Helpers helpers;
  final VoidCallback onSubmit;

  ButtonsSection(this.settingController, this.helpers, this.onSubmit);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 20, left: 30, right: 30),
          child: Container(
            alignment: Alignment.center,
            child: Obx(
              () => ElevatedButton(
                onPressed:
                    settingController.isSaving.value
                        ? null
                        : () {
                          if (settingController.formValidity.value) {
                            settingController.toggleEditingMode();
                          }
                        },
                style: ButtonStyle(
                  overlayColor:
                      settingController.isSaving.value ||
                              !settingController.formValidity.value
                          ? WidgetStatePropertyAll(Colors.transparent)
                          : WidgetStatePropertyAll(CustomColor.yellow10()),
                  backgroundColor: WidgetStatePropertyAll(CustomColor.black()),
                ),
                child: SizedBox(
                  height: helpers.scaleByHeight(0.05, 0.05),
                  width: helpers.scaleByWidth(0.3, 0.3),
                  child: Center(
                    child: Text(
                      "Edit values",
                      style: GoogleFonts.robotoMono(
                        color:
                            settingController.editingModeEnabled.value
                                ? CustomColor.yellow()
                                : CustomColor.white(),
                        fontSize: helpers.scaleByWidth(0.042, 0.035),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(bottom: 20, left: 30, right: 30),
          child: Container(
            alignment: Alignment.center,
            child: Obx(
              () => ElevatedButton(
                onPressed: settingController.isSaving.value ? () {} : onSubmit,
                style: ButtonStyle(
                  overlayColor:
                      settingController.isSaving.value ||
                              !settingController.formValidity.value
                          ? WidgetStatePropertyAll(Colors.transparent)
                          : WidgetStatePropertyAll(CustomColor.yellow10()),
                  backgroundColor: WidgetStatePropertyAll(CustomColor.black()),
                ),
                child: SizedBox(
                  height: helpers.scaleByHeight(0.05, 0.05),
                  width: helpers.scaleByWidth(0.3, 0.3),
                  child: Center(
                    child: LayoutBuilder(
                      builder: (
                        BuildContext context,
                        BoxConstraints constraints,
                      ) {
                        if (settingController.isSaving.value) {
                          return SizedBox(
                            height: constraints.maxHeight * 0.5,
                            width: constraints.maxWidth * 0.4,
                            child: CircularProgressIndicator(
                              strokeWidth: 3,
                              color: CustomColor.yellow(),
                            ),
                          );
                        } else {
                          return Text(
                            "Save values",
                            style: GoogleFonts.robotoMono(
                              color: CustomColor.white(),
                              fontSize: helpers.scaleByWidth(0.042, 0.035),
                              fontWeight: FontWeight.bold,
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
