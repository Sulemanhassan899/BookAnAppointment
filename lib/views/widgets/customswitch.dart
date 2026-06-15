// lib/widgets/custom_theme_switch.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:appointment_booking/config/theme/theme_controller.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

class CustomThemeSwitch extends StatelessWidget {
  final String lightModeText;
  final String darkModeText;
  final Color activeColor; // Color when Light Mode is ON
  final Color inactiveColor; // Color when Dark Mode is ON (thumb/track)
  final Color trackColorLight; // Track color in light mode
  final Color trackColorDark; // Track color in dark mode
  final double width;
  final double height;

  const CustomThemeSwitch({
    super.key,
    this.lightModeText = "Light Mode",
    this.darkModeText = "Dark Mode",
    this.activeColor = kPrimaryColor, // Teal like in your image
    this.inactiveColor = Colors.grey,
    this.trackColorLight = kGreyColor2,
    this.trackColorDark = kGreyColor,
    this.width = 180,
    this.height = 50,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find();

    return Obx(() {
      final isLightMode = themeController.theme == ThemeMode.light;

      return GestureDetector(
        onTap: () {
          themeController.theme == ThemeMode.light
              ? themeController.forceDark()
              : themeController.forceLight();
        },
        child: Container(
          width: width,
          height: height,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: isLightMode
                ? trackColorLight
                : trackColorDark.withOpacity(0.6),
          ),
          child: Stack(
            children: [
              // Dark Mode Text
              AnimatedOpacity(
                opacity: isLightMode ? 0.4 : 1.0,
                duration: const Duration(milliseconds: 300),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 36),
                    child: TextWidget(
                      text: darkModeText,
                      paddingLeft: 20,
                      weight: FontWeight.w600,
                      color: isLightMode ? Colors.black87 : kWhite,
                      size: 14,
                    ),
                  ),
                ),
              ),

              // Light Mode Text
              AnimatedOpacity(
                opacity: isLightMode ? 1.0 : 0.4,
                duration: const Duration(milliseconds: 300),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 36),
                    child: TextWidget(
                      text: lightModeText,
                      paddingRight: 20,
                      weight: FontWeight.w600,
                      color: isLightMode ? Colors.black87 : kWhite,
                      size: 14,
                    ),
                  ),
                ),
              ),

              // The Moving Switch Knob
              AnimatedAlign(
                alignment: isLightMode
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                child: Container(
                  width: height - 12,
                  height: height - 12,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isLightMode ? activeColor : inactiveColor,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    isLightMode ? Icons.light_mode : Icons.dark_mode,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
