import "package:flutter/material.dart";
import "package:flutter_form_builder/flutter_form_builder.dart";
import "package:get/get.dart";
import "package:project1/resources/custom_color.dart";
import "package:project1/utils/settings_controller.dart";
import "package:project1/utils/helpers.dart";
import "package:google_fonts/google_fonts.dart";

class UnitsSection extends StatelessWidget {
  final SettingsController settingController;
  final Helpers helpers;

  UnitsSection(this.settingController, this.helpers);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 40, bottom: 20, left: 30),
          child: Text(
            "Units",
            style: GoogleFonts.robotoMono(
              color: CustomColor.black(),
              fontSize: helpers.scaleByWidth(0.08, 0.06),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 20, left: 30, right: 20),
          child: Row(
            children: [
              SizedBox(
                width: helpers.scaleByWidth(0.3, 0.3),
                child: Text(
                  "Weight unit",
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
                  () => FormBuilderDropdown(
                    name: "weight",
                    initialValue: settingController.displayedWeightUnit.value,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      alignLabelWithHint: true,
                      isCollapsed: false,
                    ),
                    dropdownColor: CustomColor.white(),
                    onChanged:
                        (value) => settingController.changeWeightUnit(value!),
                    enabled: settingController.editingModeEnabled.value,
                    alignment: Alignment.center,
                    items:
                        settingController.weightUnitList
                            .map(
                              (unit) => DropdownMenuItem(
                                alignment: Alignment.center,
                                value: unit,
                                child: Text(
                                  unit,
                                  style: GoogleFonts.robotoMono(
                                    color: CustomColor.black(),
                                    fontSize: helpers.scaleByWidth(
                                      0.042,
                                      0.035,
                                    ),
                                    fontWeight: FontWeight.bold,
                                    height: 1.0,
                                  ),
                                  overflow: TextOverflow.visible,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            )
                            .toList(),
                  ),
                ),
              ),
              SizedBox(width: 10),
            ],
          ),
        ),
      ],
    );
  }
}
