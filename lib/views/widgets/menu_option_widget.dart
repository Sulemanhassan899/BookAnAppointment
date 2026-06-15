// ignore_for_file: use_super_parameters, library_private_types_in_public_api, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:bounce/bounce.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/constants/app_sizes.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

class MenuOptionPainDairy extends StatelessWidget {
  final String title;
  final String? title2;
  final VoidCallback onTap;

  const MenuOptionPainDairy({
    super.key,
    required this.title,
    required this.onTap,
    this.title2,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Bounce(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: kPrimaryColor),
              ),
              child: Padding(
                padding: AppSizes.DEFAULT,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextWidget(
                                  text: title,
                                  size: 14,
                                  weight: FontWeight.normal,
                                ),
                                if (title2 != null) // Check if title2 exists
                                  TextWidget(
                                    text: title2!,
                                    size: 12,
                                    weight: FontWeight.normal,
                                    color: kSecondaryColor.withOpacity(0.7),
                                  ),
                              ],
                            ),
                          ],
                        ),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 20,
                          color: kPrimaryColor,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Gap(10),
      ],
    );
  }
}
