import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:get/get.dart";
import "package:project1/utils/navigation_controller.dart";
import "package:project1/utils/settings_controller.dart";
import "screens/screen_layout.dart";
import "resources/custom_color.dart";
import "package:hive_ce_flutter/hive_flutter.dart";
import "package:project1/utils/workout_controller.dart";

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  await Hive.initFlutter();

  await Hive.openBox("storage");

  Get.put<SettingsController>(SettingsController());
  Get.put<NavigationController>(NavigationController());
  Get.put<WorkoutController>(WorkoutController());

  runApp(
    AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: CustomColor.black(),
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: CustomColor.black(),
        systemNavigationBarIconBrightness: Brightness.light,
        systemNavigationBarContrastEnforced: false,
      ),

      child: GetMaterialApp(
        home: ScreenLayout(),
        theme: ThemeData(scaffoldBackgroundColor: CustomColor.black()),
      ),
    ),
  );
}
