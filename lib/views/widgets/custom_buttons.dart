import 'package:flutter/material.dart';
import 'package:bounce/bounce.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

class ChangeIngImages extends StatelessWidget {
  final String label;
  final bool isPressed;
  final VoidCallback onPressed;
  final String pressedImage;
  final String unpressedImage;

  const ChangeIngImages({
    super.key,
    required this.label,
    required this.isPressed,
    required this.onPressed,
    required this.pressedImage,
    required this.unpressedImage,
  });

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: onPressed,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(shape: BoxShape.circle),
            child: Center(
              child: Image.asset(
                isPressed ? pressedImage : unpressedImage,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 8),
          TextWidget(
            text: label,
            size: 10,
            textAlign: TextAlign.center,
            color: kSecondaryColor,
            weight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}
