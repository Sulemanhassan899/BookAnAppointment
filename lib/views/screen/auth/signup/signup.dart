import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/constants/app_sizes.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/views/screen/auth/login/login.dart';
import 'package:appointment_booking/views/screen/dialogs/dialogs.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_checkbox_widget.dart';
import 'package:appointment_booking/views/widgets/custom_dropdown.dart';
import 'package:appointment_booking/views/widgets/custom_textfield.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  String selectedValue = "User";

  bool get isProvider => selectedValue == "Provider";
  bool get isUser => selectedValue == "User";

  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      backgroundColor: kbackground,

      body: AnimatedListView(
        padding: AppSizes.DEFAULT,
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
          AnimatedColumn(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// FORM CONTAINER
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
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
                  children: [
                    TextWidget(
                      text: 'Create Account',
                      size: 24,
                      weight: FontWeight.bold,
                      color: kBlack,
                    ),

                    TextWidget(
                      text: 'Please enter your details to create an account',
                      size: 14,
                      paddingTop: 10,
                      paddingBottom: 30,
                      color: kBlack,
                      textAlign: TextAlign.center,
                    ),

                    Column(
                      children: [
                        _buildTextField('Name'),
                        const Gap(10),

                        _buildTextField('Email'),
                        const Gap(10),

                        _buildPasswordField('Password'),
                        const Gap(10),

                        _buildPasswordField('Confirm Password'),
                        const Gap(10),

                        _buildTextField('Phone Number'),
                        const Gap(10),
                        CustomDropDown2(
                          marginBottom: 0,
                          labelText: "Role",
                          hint: "Select Role",
                          items: const ["Provider", "User"],
                          selectedValue: selectedValue,

                          onChanged: (value) {
                            setState(() {
                              selectedValue = value.toString().trim();
                              debugPrint("Selected Role: $selectedValue");
                            });
                          },
                        ),

                        const Gap(10),
                        if (isUser) ...[_buildTextField('Age'), const Gap(10)],

                        /// ================= PROVIDER FIELDS =================
                        if (isProvider) ...[
                          _buildTextField('License Number'),
                          const Gap(10),
                          _buildTextField('Clinic Address'),
                          const Gap(10),
                          _buildTextField('Services Offered'),
                          const Gap(10),
                        ],
                      ],
                    ),

                    const Gap(20),

                    /// TERMS CHECKBOX
                    Row(
                      children: [
                        Expanded(
                          child: CustomCheckbox(
                            onChanged: (bool value) {},
                            text:
                                'I agree to the Terms of Service and Privacy Policy',
                          ),
                        ),
                      ],
                    ),

                    const Gap(30),

                    /// BUTTON
                    MyButton(
                      backgroundColor: isProvider ? kGreyColor2 : kPrimaryColor,
                      fontColor: isProvider ? kPrimaryColor : kWhite,

                      radius: 8,
                      onTap: () {
                        DialogHelper.SuccessDialog(context);
                      },
                      buttonText: isProvider
                          ? "Register as Provider"
                          : "Create Account",
                    ),

                    const Gap(30),

                    /// LOGIN NAVIGATION
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextWidget(
                          text: 'Already have an account?',
                          size: 14,
                          paddingRight: 6,
                          weight: FontWeight.w500,
                          color: kBlack,
                        ),
                        TextWidget(
                          onTap: () {
                            Get.to(() => const LoginScreen());
                          },
                          text: 'Login in',
                          size: 14,
                          decoration: TextDecoration.underline,
                          weight: FontWeight.w500,
                          color: kPrimaryColor,
                        ),
                      ],
                    ),
                    const Gap(20),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String label) {
    return CustomTextField(
      bottom: 0,
      isExpanded: true,
      hintText: label,
      labelText: label,
      lableColor: kBlack,
      backgroundColor: kWhite,
      filled: true,
    );
  }

  /// ================= PASSWORD FIELD =================
  Widget _buildPasswordField(String label) {
    return CustomTextField(
      bottom: 0,
      isExpanded: true,
      hintText: label,
      labelText: label,
      lableColor: kBlack,
      havePrefixIcon: true,
      haveSuffixIcon: true,
      preffixWidget: CommonImageView(imagePath: Assets.imagesLock, height: 20),
      suffixWidget: GestureDetector(
        onTap: () {},
        child: CommonImageView(imagePath: Assets.imagesEye, height: 20),
      ),
      backgroundColor: kWhite,
      filled: true,
    );
  }
}
