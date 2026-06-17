// lib/main.dart
import 'package:appointment_booking/views/screen/User%20Module/home/home_dashboard.dart';
import 'package:appointment_booking/views/screen/bottom_nav_bar/bottom_navbar.dart';
import 'package:appointment_booking/views/screen/bottom_nav_bar/provider_bottom_navbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:appointment_booking/config/routes/routes.dart';
import 'package:appointment_booking/config/theme/theme_controller.dart';
import 'package:appointment_booking/constants/all_colors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  Get.put(ThemeController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      builder: (controller) => GetMaterialApp(
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: kbackground,
        ),

        debugShowCheckedModeBanner: false,
        debugShowMaterialGrid: false,
        initialRoute: AppLinks.SplashScreen,
        getPages: AppRoutes.pages,
        home: ProviderBottomNavBar(),
        defaultTransition: Transition.fadeIn,
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }
}
