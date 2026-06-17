import 'package:appointment_booking/views/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/custom_dropdown.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

class CommonDialog {
  /// Call this method to show a flexible dialog
  static void show({
    required BuildContext context,
    String? title,
    String? subtitle,
    String? imagePath,
    List<TextEditingController>? textControllers,
    List<String>? textFieldHints,
    List<String>? dropdownItems,
    String? selectedDropdownValue,
    Function(String)? onDropdownChanged,
    String? buttonText,
    VoidCallback? onButtonTap,
    String? cancelButtonText,
    VoidCallback? onCancelTap,
    List<Widget>? children,
    bool barrierDismissible = true,
  }) {
    Get.dialog(
      StatefulBuilder(
        builder: (context, setState) {
          return Material(
            color: kTransperentColor,
            child: Center(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: kWhite,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: kBlack.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (imagePath != null)
                        Center(
                          child: CommonImageView(
                            imagePath: imagePath,
                            height: 120,
                          ),
                        ),
                      if (imagePath != null) const Gap(16),
                      if (title != null)
                        TextWidget(
                          text: title,
                          size: 22,
                          weight: FontWeight.w700,
                          color: kBlack,
                          textAlign: TextAlign.center,
                        ),
                      if (title != null) const Gap(12),
                      if (subtitle != null)
                        TextWidget(
                          text: subtitle,
                          size: 16,
                          weight: FontWeight.w500,
                          color: kBlack,
                          textAlign: TextAlign.center,
                        ),
                      if (subtitle != null) const Gap(20),

                      // Text fields
                      if (textControllers != null && textFieldHints != null)
                        ...List.generate(
                          textControllers.length,
                          (index) => Column(
                            children: [
                               CustomTextField(
                                backgroundColor: kWhite,
                                hintTextFontColor: kSubText2,
                                hintTextFontSize: 16,
                                hintText: textFieldHints[index],
                                controller: textControllers[index],
                              ),
                             
                              const Gap(12),
                            ],
                          ),
                        ),

                      // Dropdown
                      if (dropdownItems != null &&
                          selectedDropdownValue != null)
                        CustomDropDown2(
                          hint: "Select Option",
                          selectedValue: selectedDropdownValue,
                          items: dropdownItems,
                          onChanged: (value) {
                            if (onDropdownChanged != null) {
                              onDropdownChanged(value.toString());
                              setState(() {});
                            }
                          },
                        ),
                      if (dropdownItems != null) const Gap(20),

                      // Extra custom widgets
                      if (children != null) ...children,

                      // Button
                      if (buttonText != null)
                        MyButton(
                          buttonText: buttonText,
                          onTap: onButtonTap ?? () => Get.back(),
                          backgroundColor: kPrimaryColor,
                          fontColor: kWhite,
                          radius: 12,
                        ),
                      if (buttonText != null) const Gap(12),

                      // Cancel button
                      if (cancelButtonText != null)
                        MyButton(
                          buttonText: cancelButtonText,
                          onTap: onCancelTap ?? () => Get.back(),
                          radius: 12,
                          backgroundColor: kWhite,
                          fontColor: kBlack,
                          outlineColor: kBorderColor,
                          hasgrad: false,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
      barrierDismissible: barrierDismissible,
      transitionDuration: const Duration(milliseconds: 200),
    );
  }
}
