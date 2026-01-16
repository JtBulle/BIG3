import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_form_builder/flutter_form_builder.dart";
import "package:form_builder_validators/form_builder_validators.dart";
import "package:get/get.dart";
import "package:project1/resources/custom_color.dart";
import "package:project1/utils/helpers.dart";
import "package:project1/utils/settings_controller.dart";
import "package:google_fonts/google_fonts.dart";

class GoalsSection extends StatelessWidget {
  final SettingsController settingController;
  final Helpers helpers;
  final GlobalKey<FormBuilderState> parentFormKey;

  GoalsSection(this.settingController, this.helpers, this.parentFormKey);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 20, left: 30),
          child: Text(
            "Goals",
            style: GoogleFonts.robotoMono(
              color: CustomColor.black(),
              fontSize: helpers.scaleByWidth(0.08, 0.06),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(bottom: 20, left: 30, right: 30),
          child: Row(
            children: [
              SizedBox(
                width: helpers.scaleByWidth(0.3, 0.3),
                child: Text(
                  "Squat",
                  style: GoogleFonts.robotoMono(
                    color: CustomColor.black(),
                    fontSize: helpers.scaleByWidth(0.042, 0.035),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(width: helpers.scaleByWidth(0.4, 0.4)),
              Expanded(
                child: Obx(
                  () => FormBuilderTextField(
                    name: "squat",
                    onChanged: (value) {
                      final validity = parentFormKey.currentState!.validate();
                      settingController.changeFormValidity(validity);
                    },
                    textAlign: TextAlign.center,

                    initialValue: settingController.currentSquatWeight.value,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                    ],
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
                    style: GoogleFonts.robotoMono(
                      color: CustomColor.black(),
                      fontSize: helpers.scaleByWidth(0.042, 0.035),
                      fontWeight: FontWeight.bold,
                    ),
                    enabled: settingController.editingModeEnabled.value,
                    validator: FormBuilderValidators.required(errorText: ""),
                  ),
                ),
              ),
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(bottom: 20, left: 30, right: 30),
          child: Row(
            children: [
              SizedBox(
                width: helpers.scaleByWidth(0.3, 0.3),
                child: Text(
                  "Bench press",
                  style: GoogleFonts.robotoMono(
                    color: CustomColor.black(),
                    fontSize: helpers.scaleByWidth(0.042, 0.035),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(width: helpers.scaleByWidth(0.4, 0.4)),
              Expanded(
                child: Obx(
                  () => FormBuilderTextField(
                    name: "benchPress",
                    onChanged: (value) {
                      final validity = parentFormKey.currentState!.validate();
                      settingController.changeFormValidity(validity);
                    },
                    textAlign: TextAlign.center,
                    initialValue: settingController.currentBenchWeight.value,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                    ],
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
                    style: GoogleFonts.robotoMono(
                      color: CustomColor.black(),
                      fontSize: helpers.scaleByWidth(0.042, 0.035),
                      fontWeight: FontWeight.bold,
                    ),
                    enabled: settingController.editingModeEnabled.value,
                    validator: FormBuilderValidators.required(errorText: ""),
                  ),
                ),
              ),
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(bottom: 20, left: 30, right: 30),
          child: Row(
            children: [
              SizedBox(
                width: helpers.scaleByWidth(0.3, 0.3),
                child: Text(
                  "Deadlift",
                  style: GoogleFonts.robotoMono(
                    color: CustomColor.black(),
                    fontSize: helpers.scaleByWidth(0.042, 0.035),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(width: helpers.scaleByWidth(0.4, 0.4)),
              Expanded(
                child: Obx(
                  () => FormBuilderTextField(
                    name: "deadlift",
                    onChanged: (value) {
                      final validity = parentFormKey.currentState!.validate();
                      settingController.changeFormValidity(validity);
                    },
                    textAlign: TextAlign.center,
                    initialValue: settingController.currentDeadliftWeight.value,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                    ],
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
                    style: GoogleFonts.robotoMono(
                      color: CustomColor.black(),
                      fontSize: helpers.scaleByWidth(0.042, 0.035),
                      fontWeight: FontWeight.bold,
                    ),
                    enabled: settingController.editingModeEnabled.value,
                    validator: FormBuilderValidators.required(errorText: ""),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
