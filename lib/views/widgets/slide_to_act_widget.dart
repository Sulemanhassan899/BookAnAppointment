import 'package:flutter/material.dart';
import 'package:action_slider/action_slider.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/generated/assets.dart';

class SlideToActWidget extends StatelessWidget {
  final String startImagePath;
  final String forwardIconPath;
  final VoidCallback? onSubmit;
  final List<Color>? gradientColors;

  const SlideToActWidget({
    super.key,
    required this.startImagePath,
    required this.forwardIconPath,
    this.onSubmit,
    this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    final List<Color> borderColors =
        gradientColors ??
        [Colors.white.withOpacity(0), Colors.white.withOpacity(0.6)];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          border: GradientBoxBorder(
            gradient: LinearGradient(
              colors: borderColors,
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            width: 2,
          ),
        ),
        child: ActionSlider.standard(
          rolling: true,
          sliderBehavior: SliderBehavior.move,
          width: double.infinity,
          height: 70,
          backgroundColor: Colors.transparent,
          toggleColor: Colors.white,
          icon: CommonImageView(
            imagePath: startImagePath,
            height: 60,
            fit: BoxFit.contain,
          ),
          loadingIcon: CircularProgressIndicator(color: Colors.black),
          successIcon: Container(),
          action: (controller) async {
            controller.loading();
            await Future.delayed(const Duration(seconds: 1));
            controller.success();
            if (onSubmit != null) {
              onSubmit!();
            }
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "Let's Start",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 30),
              CommonImageView(imagePath: forwardIconPath, height: 25),
              const SizedBox(width: 15),
            ],
          ),
        ),
      ),
    );
  }
}
