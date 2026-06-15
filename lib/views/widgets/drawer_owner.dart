import 'dart:ui';

import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/constants/app_sizes.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_animated_row.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

class MenuItemModel {
  final String img;
  final String title;
  final VoidCallback onTap;

  MenuItemModel({required this.img, required this.title, required this.onTap});
}

class OwnerCustomDrawer extends StatelessWidget {
  final VoidCallback onCloseDrawer;
  final String avatarImagePath;
  final List<MenuItemModel> menuItems;

  const OwnerCustomDrawer({
    super.key,
    required this.onCloseDrawer,
    required this.avatarImagePath,
    required this.menuItems,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        width: 250,
        backgroundColor: kbackground,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: kPrimaryColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              padding: AppSizes.DEFAULT,
              child: AnimatedColumn(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CommonImageView(imagePath: avatarImagePath, height: 90),
                    ],
                  ),
                  const SizedBox(width: 12),
                  TextWidget(
                    text: "Smuel Smith",
                    size: 16,
                    textAlign: TextAlign.center,
                    color: kWhite,
                    weight: FontWeight.w700,
                  ),
                  TextWidget(
                    text: "smuelsmith@gmail.com",
                    size: 12,
                    textAlign: TextAlign.center,
                    color: kWhite,
                    weight: FontWeight.w600,
                  ),
                  Gap(10),
                  MyButton(
                    onTap: () {},
                    buttonText: "Dashboard",
                    backgroundColor: kbackground,
                    hasicon: true,
                    fontColor: kPrimaryColor,
                  ),
                ],
              ),
            ),
            Gap(20),
            Expanded(
              child: ListView(
                children: [
                  for (final item in menuItems)
                    MenuItems(
                      img: item.img,
                      title: item.title,
                      onTap: item.onTap,
                    ),
                  Gap(20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuItems extends StatelessWidget {
  const MenuItems({
    super.key,
    required this.img,
    required this.title,
    required this.onTap,
  });

  final String img;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      margin: EdgeInsets.symmetric(vertical: 6, horizontal: 22),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kPrimaryColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Bounce(
        onTap: onTap,
        child: AnimatedRow(
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 10,
          children: [
            CommonImageView(imagePath: img, height: 25),
            TextWidget(
              text: title,
              size: 12,
              color: kWhite,
              weight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}
