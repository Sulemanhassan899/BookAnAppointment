import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:appointment_booking/constants/all_colors.dart';

import 'package:appointment_booking/views/widgets/text_widget.dart';

class TaskGroup extends StatelessWidget {
  final String title;
  final double progress;
  final Color color;
  final String title2;
  final String title3;

  const TaskGroup({
    super.key,
    required this.title,
    required this.progress,
    required this.color,
    required this.title2,
    required this.title3,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextWidget(
          text: title3,
          size: 16,
          color: color,
          weight: FontWeight.w700,
        ),
        Gap(20),
        Stack(
          alignment: Alignment.center,
          children: [
            // Background Circle
            SizedBox(
              width: 100,
              height: 100,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 6,
                strokeCap: StrokeCap.round,
                backgroundColor: kGreyColor2,
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
            // Percentage Text
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextWidget(
                  text: title,
                  paddingTop: 10,
                  size: 13,
                  weight: FontWeight.w500,
                ),
                Gap(5),
                TextWidget(
                  text: title2,
                  size: 12,
                  color: kSecondaryColor,
                  weight: FontWeight.normal,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
