import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/views/screen/auth/login/login.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      Get.off(() => const LoginScreen());
    });
  }

  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      backgroundColor: kbackground,

      body: AnimatedColumn(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Animate(
              effects: const [
                MoveEffect(
                  duration: Duration(milliseconds: 500),
                  begin: Offset(0, 20),
                ),
              ],
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CommonImageView(
                    imagePath: Assets.imagesLogoMain,
                    height: 250,
                    radius: 20,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
