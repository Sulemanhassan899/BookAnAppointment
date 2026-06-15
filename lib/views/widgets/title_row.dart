import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';

import 'package:appointment_booking/views/widgets/custom_animated_row.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

class TitleRow extends StatelessWidget {
  const TitleRow({
    super.key,
    this.hasseeall = true,
    this.title,
    this.ontap,
    this.img,
  });
  final bool? hasseeall;
  final VoidCallback? ontap;
  final String? title;
  final String? img;
  @override
  Widget build(BuildContext context) {
    return AnimatedRow(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          children: [
            TextWidget(
              text: title ?? 'New Jobs',
              color: kBlack,
              size: 16,
              paddingRight: 10,
              weight: FontWeight.bold,
            ),
            CommonImageView(imagePath: img, height: 18),
          ],
        ),
        const Spacer(),
        if (hasseeall == true)
          Bounce(
            onTap: ontap,
            child: const TextWidget(
              text: 'See all',
              color: kPrimaryColor,
              size: 14,
              weight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}
