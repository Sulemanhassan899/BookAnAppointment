import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/constants/app_sizes.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/views/screen/dialogs/dialogs.dart';
import 'package:appointment_booking/views/screen/User%20Module/setting/change_password.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/setting/edit_profile.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/setting/manage_locations.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/setting/manage_staff.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/setting/manage_availability.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/setting/manage_subscription.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/setting/manage_payment_methods.dart';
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

class ProviderSettingMainScreen extends StatefulWidget {
  const ProviderSettingMainScreen({super.key});

  @override
  State<ProviderSettingMainScreen> createState() =>
      _ProviderSettingMainScreenState();
}

class _ProviderSettingMainScreenState extends State<ProviderSettingMainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kbackground,
      appBar: CustomAppBarSimpleGreen(
        title: "User profile",
        showLeading: false,
      ),
      body: AnimatedListView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        children: [
          // ───────── PROFILE HEADER (UNCHANGED) ─────────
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
                      children: [
                        const SizedBox(height: 30),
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

          /// ───────── SECTION 1 ─────────
          _sectionTitle("ACCOUNT & PROFILE"),

          ProfileRow(
            OnTap: () {
              Get.to(() => const EditProfileScreen());
            },
            img: Assets.imagesPrivacy,
            text: "Public Profile",
            subText: "Manage how patients see you",
          ),

          ProfileRow(
            OnTap: () {
              Get.to(() => const ManageLocationsScreen());
            },
            img: Assets.imagesTerms,
            text: "Locations",
            subText: "Branch and clinic addresses",
          ),

          /// ───────── SECTION 2 ─────────
          _sectionTitle("OPERATIONS"),

          ProfileRow(
            OnTap: () {
              Get.to(() => const ManageAvailabilityScreen());
            },
            img: Assets.imagesNotificationBlack,
            text: "Availability",
            subText: "Set working hours and breaks",
          ),

          ProfileRow(
            OnTap: () {
              Get.to(() => const ManageStaffScreen());
            },
            img: Assets.imagesPrivacy,
            text: "Staff",
            subText: "Team members and permissions",
          ),

          /// ───────── SECTION 3 ─────────
          _sectionTitle("FINANCE & BILLING"),

          ProfileRow(
            OnTap: () {
              Get.to(() => const ManageSubscriptionScreen());
            },
            img: Assets.imagesTerms,
            text: "Subscription & Payments",
          ),

          ProfileRow(
            OnTap: () {
              Get.to(() => const ManagePaymentMethodsScreen());
            },
            img: Assets.imagesNotificationBlack,
            text: "Payment Methods",
          ),

          /// ───────── SUPPORT (YOUR OLD ITEMS) ─────────
          _sectionTitle("SUPPORT"),

          ProfileRow(
            OnTap: () {
              Get.to(() => PrivacyPolicyScreen());
            },
            img: Assets.imagesPrivacy,
            text: "Privacy Policy",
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

          const Gap(20),
        ],
      ),
    );
  }
}

class ProfileRow extends StatelessWidget {
  final String img;
  final String text;
  final String? subText;
  final VoidCallback OnTap;

  const ProfileRow({
    super.key,
    required this.img,
    required this.text,
    required this.OnTap,
    this.subText,
  });

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: OnTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: kWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: kBorderColor.withOpacity(0.2)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            /// ICON CIRCLE (LIKE IMAGE)
            CommonImageView(imagePath: img, height: 40),

            const Gap(12),

            /// TEXTS
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget(text: text, size: 15, weight: FontWeight.w600),
                  if (subText != null)
                    TextWidget(text: subText!, size: 12, color: kSubText),
                ],
              ),
            ),

            /// ARROW
            Icon(Icons.arrow_forward_ios, size: 16, color: kSubText),
          ],
        ),
      ),
    );
  }
}

Widget _sectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.only(top: 16, bottom: 12),
    child: TextWidget(
      text: title,
      size: 13,
      weight: FontWeight.w600,
      color: kSubText,
    ),
  );
}
