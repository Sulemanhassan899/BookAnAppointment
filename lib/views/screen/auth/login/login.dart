import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/constants/app_sizes.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/home/provider_dashboard.dart';
import 'package:appointment_booking/views/screen/User%20Module/home/home_dashboard.dart';
import 'package:appointment_booking/views/screen/auth/forgot_password/forgot_password.dart';
import 'package:appointment_booking/views/screen/auth/signup/signup.dart';
import 'package:appointment_booking/views/screen/bottom_nav_bar/bottom_navbar.dart';
import 'package:appointment_booking/views/screen/bottom_nav_bar/provider_bottom_navbar.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_checkbox_widget.dart';
import 'package:appointment_booking/views/widgets/custom_textfield.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // ── Controllers ──────────────────────────────────────────────────────────
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // ── State ─────────────────────────────────────────────────────────────────
  bool _isPasswordVisible = false;
  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ── Login logic ───────────────────────────────────────────────────────────
  void _handleLogin() {
    // Read directly from controller — no trim on reference, trim on value
    final String email = _emailController.text.trim().toLowerCase();
    final String password = _passwordController.text.trim();

    // Debug print so you can see what's actually being read
    debugPrint('LOGIN → email: "$email" | password: "$password"');

    // 1. Empty check
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Error',
        'Please fill all fields',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // 2. Hardcoded credentials — checked BEFORE email format validation
    //    so "provider" and "user" (which have no @) are matched first
    if (email == 'provider' && password == '1234') {
      Get.offAll(() => const ProviderBottomNavBar());
      return;
    }

    if (email == 'user' && password == '1234') {
      Get.offAll(() => BottomNavBar());
      return;
    }

    // 3. Email format check (only for real-email logins)
    if (!email.contains('@')) {
      Get.snackbar(
        'Error',
        'Invalid email format',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // 4. No matching credentials
    Get.snackbar(
      'Login Failed',
      'Incorrect email or password',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      backgroundColor: kbackground,

      body: AnimatedListView(
        padding: EdgeInsets.zero,
        children: [
          AnimatedColumn(
            padding: AppSizes.DEFAULT,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ── Logo ───────────────────────────────────────────────────
              CommonImageView(
                imagePath: Assets.imagesLogoMain,
                height: 120,
                radius: 20,
              ),
              const Gap(20),

              // ── Card ───────────────────────────────────────────────────
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 40,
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
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // ── Heading ──────────────────────────────────────────
                    TextWidget(
                      text: 'Welcome Back!',
                      size: 24,
                      weight: FontWeight.bold,
                      color: kBlack,
                    ),
                    TextWidget(
                      text: 'Login to manage your health appointments.',
                      size: 14,
                      paddingTop: 10,
                      paddingBottom: 30,
                      color: kBlack,
                      textAlign: TextAlign.center,
                    ),

                    // ── Email field ──────────────────────────────────────
                    // Kept inside Row > Expanded exactly like the original
                    // to ensure CustomTextField receives the same layout
                    // constraints it was designed for
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: _emailController, // ← named controller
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

                    const Gap(20),

                    // ── Password field ───────────────────────────────────
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller:
                                _passwordController, // ← named controller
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

                    const Gap(30),

                    // ── Remember me + Forgot password ────────────────────
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Flexible(
                          child: CustomCheckbox(
                            onChanged: (bool value) {
                              setState(() => _rememberMe = value);
                            },
                            text: 'Remember Me',
                          ),
                        ),
                        TextWidget(
                          onTap: () {
                            Get.to(() => const ForgotPasswordScreen());
                          },
                          text: 'Forgot Password?',
                          size: 14,
                          decoration: TextDecoration.underline,
                          weight: FontWeight.w500,
                          color: kPrimaryColor,
                        ),
                      ],
                    ),

                    const Gap(30),

                    // ── Login button ─────────────────────────────────────
                    MyButton(
                      backgroundColor: kPrimaryColor,
                      radius: 8,
                      onTap: _handleLogin,
                      buttonText: 'Login',
                    ),

                    const Gap(30),

                    // ── Sign up link ─────────────────────────────────────
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextWidget(
                          text: "Don't have an account?",
                          size: 14,
                          paddingRight: 6,
                          weight: FontWeight.w500,
                          color: kBlack,
                        ),
                        TextWidget(
                          onTap: () {
                            Get.to(() => const SignUpScreen());
                          },
                          text: 'Sign Up',
                          size: 14,
                          decoration: TextDecoration.underline,
                          weight: FontWeight.w500,
                          color: kPrimaryColor,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
