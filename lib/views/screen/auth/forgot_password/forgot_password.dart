import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/constants/app_sizes.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/views/screen/auth/signup/signup.dart';
import 'package:appointment_booking/views/screen/dialogs/dialogs.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_checkbox_widget.dart';
import 'package:appointment_booking/views/widgets/custom_textfield.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      backgroundColor: kbackground,

      body: AnimatedColumn(
        padding: AppSizes.DEFAULT,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Bounce(
                onTap: () {
                  Get.back();
                },
                child: CommonImageView(
                  imagePath: Assets.imagesBack,
                  height: 40,
                  radius: 20,
                ),
              ),
              CommonImageView(
                imagePath: Assets.imagesLogoMain,
                height: 120,
                radius: 20,
              ),
              SizedBox(width: 50),
            ],
          ),
          Gap(20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            decoration: BoxDecoration(
              color: kWhite,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: kBlack.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextWidget(
                  text: 'Forgot Password?',
                  size: 24,
                  weight: FontWeight.bold,
                  color: kBlack,
                ),
                TextWidget(
                  text:
                      'Enter your email address and we will send you a link to reset your password.',
                  size: 14,
                  paddingTop: 10,
                  paddingBottom: 30,
                  color: kBlack,
                  textAlign: TextAlign.center,
                ),
                Column(
                  spacing: 20,
                  children: [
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
                Gap(30),
                MyButton(
                  backgroundColor: kPrimaryColor,
                  radius: 8,

                  onTap: () {
                    DialogHelper.ResetPasswordDialog(context);
                  },
                  buttonText: 'Send Reset Link',
                ),
                Gap(30),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
