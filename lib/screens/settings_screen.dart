import "package:flutter/material.dart";
import "package:flutter_form_builder/flutter_form_builder.dart";
import "package:get/get.dart";
import "package:project1/utils/helpers.dart";
import "package:project1/utils/settings_controller.dart";
import "package:project1/widgets/buttons_section.dart";
import "package:project1/widgets/goals_section.dart";
import "package:project1/widgets/units_section.dart";

class SettingsScreen extends StatelessWidget {
  static final _formKey = GlobalKey<FormBuilderState>();

  final SettingsController settingController = Get.find<SettingsController>();

  void _submit() {
    if (_formKey.currentState!.saveAndValidate()) {
      settingController.saveSettings(_formKey.currentState!.value);

      if (settingController.editingModeEnabled.value) {
        settingController.toggleEditingMode();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final helpers = Helpers(context);

    return FormBuilder(
      key: _formKey,
      child: ListView(
        physics: ClampingScrollPhysics(),
        children: [
          UnitsSection(settingController, helpers),
          GoalsSection(settingController, helpers, _formKey),
          ButtonsSection(settingController, helpers, _submit),
        ],
      ),
    );
  }
}
