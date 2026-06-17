import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/constants/app_sizes.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/views/screen/dialogs/dialogs.dart';
import 'package:appointment_booking/views/screen/User%20Module/setting/change_password.dart';
import 'package:appointment_booking/views/screen/User%20Module/setting/edit_profile.dart';
import 'package:appointment_booking/views/screen/User%20Module/setting/privacy.dart';
import 'package:appointment_booking/views/screen/User%20Module/setting/settings_notification.dart';
import 'package:appointment_booking/views/screen/User%20Module/setting/terms.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_animated_row.dart';
import 'package:appointment_booking/views/widgets/custom_appbar.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SettingMainScreen extends StatefulWidget {
  const SettingMainScreen({super.key});

  @override
  State<SettingMainScreen> createState() => _SettingMainScreenState();
}

class _SettingMainScreenState extends State<SettingMainScreen> {
  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      backgroundColor: kbackground,
      appBar: CustomAppBarSimpleBlue(title: "User profile"),
      body: AnimatedListView(
        padding: AppSizes.DEFAULT,
        children: [
          SizedBox(
            height: 260,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                Positioned(
                  top: 40,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.only(
                      left: 20,
                      right: 20,
                      top: 40,
                      bottom: 20,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: kPrimaryColor.withOpacity(0.2),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 30), // space for avatar
                        TextWidget(
                          text: "Sameul smith",
                          size: 20,
                          paddingBottom: 6,
                          weight: FontWeight.w600,
                        ),

                        TextWidget(
                          text: "Samuel@gmail.com",
                          size: 14,
                          paddingBottom: 16,
                          color: kSubText,
                          weight: FontWeight.w400,
                        ),

                        MyButton(
                          buttonText: "Edit Profile",
                          backgroundColor: kPrimaryColor,
                          hasicon: true,
                          radius: 6,
                          fontColor: kWhite,
                          choiceIcon: Assets.imagesPen,
                          onTap: () {
                            Get.to(() => EditProfileScreen());
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                CommonImageView(imagePath: Assets.imagesUpload, height: 100),
              ],
            ),
          ),
          TextWidget(
            paddingTop: 16,
            text: "Support",
            size: 16,
            paddingBottom: 16,
            weight: FontWeight.w700,
          ),
          ProfileRow(
            OnTap: () {
              Get.to(() => PrivacyPolicyScreen());
            },
            img: Assets.imagesPrivacy,
            text: "Privacy Policy",
          ),
          ProfileRow(
            OnTap: () {
              Get.to(() => ChangePasswordScreen());
            },
            img: Assets.imagesPasswordKey,
            text: "Change Password",
          ),
          ProfileRow(
            OnTap: () {
              Get.to(() => TermsScreen());
            },
            img: Assets.imagesTerms,
            text: "Terms & Conditions",
          ),
          ProfileRow(
            OnTap: () {
              Get.to(() => SettingsNotificationScreen());
            },
            img: Assets.imagesNotificationBlack,
            text: "Notification Settings",
          ),

          ProfileRow(
            OnTap: () {
              DialogHelper.LogoutDialog(context);
            },
            img: Assets.imagesLogoutNew,
            text: "Logout",
          ),
          Gap(20),
        ],
      ),
    );
  }
}

class ProfileRow extends StatelessWidget {
  final String img;
  final String text;
  final VoidCallback OnTap;

  const ProfileRow({
    super.key,
    required this.img,
    required this.text,
    required this.OnTap,
  });

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: OnTap,
      child: Container(
        padding: EdgeInsets.all(10),
        margin: EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: kPrimaryColor),
        ),
        child: AnimatedRow(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              spacing: 6,
              children: [
                CommonImageView(imagePath: img, height: 24),
                TextWidget(text: text, size: 14, weight: FontWeight.w500),
              ],
            ),
            CommonImageView(imagePath: Assets.imagesArrowRight, height: 24),
          ],
        ),
      ),
    );
  }
}
