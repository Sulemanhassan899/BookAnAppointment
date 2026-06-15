import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/constants/app_sizes.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/views/screen/auth/login/login.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_animated_row.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class DialogHelper {
  static void SuccessDialog(BuildContext context) {
    Get.dialog(
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 30, horizontal: 38),
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: kWhite,
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            child: AnimatedColumn(
              children: [
                const Gap(20),
                CommonImageView(
                  imagePath: Assets.imagesScuess2,
                  height: 151,
                  width: 171,
                ),
                const Gap(20),
                TextWidget(
                  text: "Verification Complete!",
                  size: 16,
                  color: kBlack,
                  weight: FontWeight.w600,
                  textAlign: TextAlign.center,
                ),
                const Gap(10),
                TextWidget(
                  text: "Thanks for your patience. Enjoy the features of app",
                  size: 12,
                  color: kBlack,
                  paddingBottom: 32,
                  weight: FontWeight.w500,
                  textAlign: TextAlign.center,
                ),
                MyButton(
                  buttonText: 'Done',
                  hasgrad: true,
                  onTap: () {
                    Get.offAll(() => LoginScreen());
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static void ResetPasswordDialog(BuildContext context) {
    Get.dialog(
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 30, horizontal: 38),
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: kWhite,
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            child: AnimatedColumn(
              children: [
                const Gap(20),
                CommonImageView(
                  imagePath: Assets.imagesScuess2,
                  height: 151,
                  width: 171,
                ),
                const Gap(20),
                TextWidget(
                  text: "Link Sent to email successfully!",
                  size: 16,
                  color: kBlack,
                  weight: FontWeight.w600,
                  textAlign: TextAlign.center,
                ),
                const Gap(10),
                TextWidget(
                  text:
                      "Thanks for your patience. Please check your email to reset your password.",
                  size: 12,
                  color: kBlack,
                  paddingBottom: 32,
                  weight: FontWeight.w500,
                  textAlign: TextAlign.center,
                ),
                MyButton(
                  buttonText: 'Done',
                  hasgrad: true,
                  onTap: () {
                    Get.offAll(() => LoginScreen());
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static void LogoutDialog(BuildContext context) {
    Get.dialog(
      AnimatedColumn(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: AppSizes.DEFAULT,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: kWhite,
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            child: AnimatedColumn(
              children: [
                Container(
                  height: 6,
                  width: 48,
                  decoration: BoxDecoration(
                    color: kGreyColor50,
                    borderRadius: BorderRadius.all(Radius.circular(16)),
                  ),
                ),
                const SizedBox(height: 16),
                TextWidget(
                  text: "Logout",
                  size: 24,
                  color: kBlack,
                  weight: FontWeight.w700,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                TextWidget(
                  text: "Are you sure you want to logout?",
                  size: 14,
                  color: kBlack,
                  paddingBottom: 16,
                  weight: FontWeight.w500,
                  textAlign: TextAlign.center,
                ),
                AnimatedRow(
                  spacing: 10,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: MyBorderButton(
                        hasgrad: true,
                        buttonText: 'Yes',
                        fontColor: kBlack,
                        onTap: () {
                          Get.offAll(() => LoginScreen());
                        },
                      ),
                    ),
                    Expanded(
                      child: MyButton(
                        hasgrad: true,
                        backgroundColor: kredColor,
                        buttonText: 'No',
                        onTap: () {
                          Get.back();
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
