import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

class ExerciseCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String description;
  final VoidCallback? onTap;

  const ExerciseCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: kgreenColor),
          color: kgreenColor,
          borderRadius: BorderRadius.circular(12),
          // border: Border.all(color: kGreyDividerTextFeildColor),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              // Image container
              Container(
                child: CommonImageView(
                  imagePath: imageUrl,
                  width: 73,
                  height: 65,
                  radius: 10,
                ),
              ),
              // Text content
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextWidget(
                        text: title,
                        size: 14,

                        weight: FontWeight.bold,
                      ),
                      SizedBox(height: 8),
                      TextWidget(
                        text: description,
                        size: 10,
                        weight: FontWeight.normal,
                        color: kSecondaryColor,
                      ),
                    ],
                  ),
                ),
              ),
              // Next button
              Padding(
                padding: EdgeInsets.only(right: 16, top: 40),
                child: TextWidget(
                  text: "Next".tr,
                  size: 10,
                  weight: FontWeight.normal,
                  color: kPrimaryColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
