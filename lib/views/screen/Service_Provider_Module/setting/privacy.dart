import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/constants/app_sizes.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_appbar.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      backgroundColor: kbackground,
      appBar: CustomAppBarSimpleGreen(
        showLeading: true,
        title: "Privacy Policy",
      ),
      body: AnimatedListView(
        padding: AppSizes.DEFAULT,
        children: [
          TextWidget(
            text: "Introduction",
            size: 16,
            color: kBlack,
            paddingBottom: 6,
            weight: FontWeight.w700,
          ),
          TextWidget(
            text:
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fusce non est vel neque suscipit tristique. Integer ullamcorper leo ut metus ultricies, eu suscipit tellus tempor."
                    ,
            size: 12,
            paddingBottom: 6,
            color: kSubText,
            weight: FontWeight.w500,
          ),
          Gap(16),

          TextWidget(
            text:
                "\u2022 Lorem ipsum dolor sit amet, consec adipiscing elit, sed do eiusmod tempor incididunt."
                    ,
            size: 12,
            color: kSubText,
            weight: FontWeight.w500,
          ),
          TextWidget(
            text:
                "\u2022 Lorem ipsum dolor sit amet, consec adipiscing elit, sed do eiusmod tempor incididunt."
                    ,
            size: 12,
            paddingBottom: 6,
            color: kSubText,
            weight: FontWeight.w500,
          ),
          TextWidget(
            text:
                "\u2022 Lorem ipsum dolor sit amet, consec adipiscing elit, sed do eiusmod tempor incididunt."
                    ,
            size: 12,
            paddingBottom: 6,
            color: kSubText,
            weight: FontWeight.w500,
          ),
          Gap(16),
          TextWidget(
            text: "Information we collect",
            size: 16,
            color: kBlack,
            paddingBottom: 6,
            weight: FontWeight.w700,
          ),
          TextWidget(
            text:
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fusce non est vel neque suscipit tristique. Integer ullamcorper leo ut metus ultricies, eu suscipit tellus tempor."
                    ,
            size: 12,
            paddingBottom: 6,
            color: kSubText,
            weight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
