import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/custom_animated_row.dart';

import 'common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

class ProfileMenuItem extends StatelessWidget {
  final String title;
  final String icon;
  final String icon2;
  final VoidCallback ontap;
  final Color? titleColor;
  const ProfileMenuItem({
    super.key,
    required this.title,
    required this.icon,
    required this.icon2,

    required this.ontap,
    this.titleColor,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: AnimatedRow(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CommonImageView(imagePath: icon, width: 36, height: 36),
              Gap(20),
              TextWidget(
                text: title,
                color: titleColor ?? kBlack,
                size: 16,
                weight: FontWeight.w500,
                paddingLeft: 6,
              ),
            ],
          ),

          CommonImageView(imagePath: icon2, width: 22, height: 22),
        ],
      ),
    );
  }
}
