import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/screen/dialogs/dialogs.dart';
import 'package:appointment_booking/views/widgets/bottom_nav_bar_widget.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_appbar.dart';
import 'package:appointment_booking/views/widgets/custom_textfield.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:appointment_booking/constants/app_sizes.dart';
import 'package:appointment_booking/generated/assets.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final FocusNode _focusNodePassword = FocusNode();
  final FocusNode _focusNodeConfrimPassword = FocusNode();
  // ── Controllers ──────────────────────────────────────────────────────────
  final TextEditingController _ConfrimPassword = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // ── State ─────────────────────────────────────────────────────────────────
  bool _isPasswordVisible = false;
  bool _isConfrimPassword = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (_focusNodePassword.hasFocus || _focusNodeConfrimPassword.hasFocus) {
          _focusNodePassword.unfocus();
          _focusNodeConfrimPassword.unfocus();
        }
      },
      child: Scaffold(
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
        appBar: CustomAppBarSimpleGreen(title: "Change Password"),
        body: AnimatedListView(
          padding: AppSizes.DEFAULT,
          children: [
            TextWidget(
              text: "Change Password",
              size: 16,
              color: kBlack,
              paddingBottom: 16,
              weight: FontWeight.w700,
            ),

            // ── Password field ───────────────────────────────────
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: _passwordController, // ← named controller
                    isExpanded: true,
                    hintText: 'Password',
                    labelText: 'Password',
                    lableColor: kBlack,
                    obscureText: !_isPasswordVisible,
                    havePrefixIcon: true,
                    haveSuffixIcon: true,
                    suffixWidget: GestureDetector(
                      onTap: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                      child: CommonImageView(
                        imagePath: Assets.imagesEye,
                        height: 20,
                      ),
                    ),
                    preffixWidget: CommonImageView(
                      imagePath: Assets.imagesLock,
                      height: 20,
                    ),
                    backgroundColor: kWhite,
                    filled: true,
                  ),
                ),
              ],
            ),

            // ── Password field ───────────────────────────────────
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: _ConfrimPassword, // ← named controller
                    isExpanded: true,
                    hintText: 'Password',
                    labelText: 'Password',
                    lableColor: kBlack,
                    obscureText: !_isConfrimPassword,
                    havePrefixIcon: true,
                    haveSuffixIcon: true,
                    suffixWidget: GestureDetector(
                      onTap: () {
                        setState(() {
                          _isConfrimPassword = !_isConfrimPassword;
                        });
                      },
                      child: CommonImageView(
                        imagePath: Assets.imagesEye,
                        height: 20,
                      ),
                    ),
                    preffixWidget: CommonImageView(
                      imagePath: Assets.imagesLock,
                      height: 20,
                    ),
                    backgroundColor: kWhite,
                    filled: true,
                  ),
                ),
              ],
            ),
            Gap(10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget(
                    text: "\u2022 Minimum 8 Characters ",
                    color: kSubText,
                    weight: FontWeight.w500,
                  ),
                  TextWidget(
                    text: "\u2022 Minimum 8 Characters",
                    color: kSubText,
                    weight: FontWeight.w500,
                  ),
                  TextWidget(
                    text: "\u2022 1 Uppercase",
                    color: kSubText,
                    weight: FontWeight.w500,
                  ),
                  TextWidget(
                    text: "\u2022 1 Lowercase",
                    color: kSubText,
                    weight: FontWeight.w500,
                  ),
                  TextWidget(
                    text: "\u2022 1 Number",
                    color: kSubText,
                    weight: FontWeight.w500,
                  ),
                  TextWidget(
                    text: "\u2022 1 Special Character",
                    color: kSubText,
                    weight: FontWeight.w500,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
