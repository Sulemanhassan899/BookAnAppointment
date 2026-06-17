import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/constants/app_sizes.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/views/widgets/bottom_nav_bar_widget.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_appbar.dart';
import 'package:appointment_booking/views/widgets/custom_textfield.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      backgroundColor: kbackground,
      bottomNavigationBar: CustomBottomNavigationBarWidget(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                MyButton(
                  buttonText: "Update",
                  onTap: () {
                    Get.back();
                    //  DialogHelper.EditProfileDialog(context);
                  },
                ),
                Gap(20),
              ],
            ),
          ),
        ],
      ),
      appBar: CustomAppBarSimpleGreen(title: "Edit profile"),
      body: AnimatedListView(
        padding: AppSizes.DEFAULT,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                children: [
                  ClipOval(
                    child: CommonImageView(
                      imagePath: Assets.imagesUpload,
                      height: 100,
                      width: 100,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CommonImageView(
                      imagePath: Assets.imagesEdit2,
                      height: 34,
                      width: 34,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextWidget(
                text: "Sameul",
                size: 16,
                color: kBlack,
                paddingTop: 6,
                weight: FontWeight.w500,
              ),
              TextWidget(
                text: "Samuel@gmail.com",
                size: 12,
                paddingBottom: 40,
                color: kBlack,
                weight: FontWeight.w500,
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  isExpanded: true,
                  hintText: 'Name',
                  labelText: 'Name',
                  lableColor: kBlack,
                  havePrefixIcon: true,
                  preffixWidget: CommonImageView(
                    imagePath: Assets.imagesEmail,
                    height: 20,
                  ),
                  backgroundColor: kWhite,
                  filled: true,
                ),
              ),
            ],
          ),

          const Gap(20),

          // ── Password field ───────────────────────────────────
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  isExpanded: true,
                  hintText: 'Email',
                  labelText: 'Email',
                  lableColor: kBlack,
                  havePrefixIcon: true,
                  preffixWidget: CommonImageView(
                    imagePath: Assets.imagesEmail,
                    height: 20,
                  ),
                  backgroundColor: kWhite,
                  filled: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
