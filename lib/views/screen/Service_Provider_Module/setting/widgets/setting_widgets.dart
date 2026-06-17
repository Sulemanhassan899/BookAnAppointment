import 'package:appointment_booking/views/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:bounce/bounce.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';

/// Clean card style groupings for setting inputs
class SettingsCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double? radius;

  const SettingsCard({
    super.key,
    required this.child,
    this.padding,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(radius ?? 12),
        border: Border.all(color: kBorderColor.withOpacity(0.4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// Headings with spacing and optional description below
class SettingsSectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;

  const SettingsSectionHeader({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget(
            text: title,
            size: 16,
            weight: FontWeight.w700,
            color: kBlack,
          ),
          if (subtitle != null) ...[
            const Gap(4),
            TextWidget(
              text: subtitle!,
              size: 12,
              color: kSubText,
              weight: FontWeight.w400,
            ),
          ],
        ],
      ),
    );
  }
}

/// Alert/Status Banner - e.g. for showing active subscription status in light green
class SettingsInfoBanner extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? textColor;

  const SettingsInfoBanner({
    super.key,
    required this.text,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: backgroundColor ?? kgreenColorLight.withOpacity(0.6),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: kSecondaryGreenColor.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: TextWidget(
        text: text,
        size: 13,
        color: textColor ?? kSecondaryGreenColor,
        weight: FontWeight.w600,
      ),
    );
  }
}

/// Reusable social links inputs with branding icons
class SocialLinkInput extends StatelessWidget {
  final String label;
  final String prefixIcon;
  final TextEditingController controller;
  final String hint;

  const SocialLinkInput({
    super.key,
    required this.label,
    required this.prefixIcon,
    required this.controller,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          CommonImageView(imagePath: prefixIcon, height: 30),
          const Gap(12),
          Expanded(
            child: CustomTextField(
              isExpanded: true,
              haveLebelText: false,
              labelText: "",
              hintText: "Describe your clinic's services...",
              lableColor: kBlack,
              txtColor: kBlack,
              backgroundColor: kWhite,
              controller: controller,
              maxlines: 1,
              bottom: 0,
            ),
          ),
        ],
      ),
    );
  }
}

/// Reusable popup dialog framing for add/edit dialogs matching design guidelines
class SettingsDialogFrame extends StatelessWidget {
  final String title;
  final Widget child;
  final VoidCallback onClose;

  const SettingsDialogFrame({
    super.key,
    required this.title,
    required this.child,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: kTransperentColor,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Container(
        decoration: BoxDecoration(
          color: kWhite,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: kBorderColor.withOpacity(0.5)),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.add_circle_outline,
                          color: kPrimaryColor,
                          size: 22,
                        ),
                        const Gap(8),
                        TextWidget(
                          text: title,
                          size: 16,
                          weight: FontWeight.w700,
                          color: kBlack,
                        ),
                      ],
                    ),
                    Bounce(
                      onTap: onClose,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: kBorderColor),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: TextWidget(
                          text: "Close",
                          size: 12,
                          color: kBlack,
                          weight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Body
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: child,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Generic Table layout with headers and horizontal scroll, premium looking styling
class CustomTable extends StatelessWidget {
  final List<String> headers;
  final List<List<Widget>> rows;
  final List<double>? columnWidths;

  const CustomTable({
    super.key,
    required this.headers,
    required this.rows,
    this.columnWidths,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: kBorderColor.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Container(
              decoration: BoxDecoration(
                color: kbackground,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
              child: Row(
                children: List.generate(headers.length, (index) {
                  final double width =
                      columnWidths != null && columnWidths!.length > index
                      ? columnWidths![index]
                      : 100.0;
                  return Container(
                    width: width,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    alignment: Alignment.centerLeft,
                    child: TextWidget(
                      text: headers[index].toUpperCase(),
                      size: 11,
                      weight: FontWeight.w700,
                      color: kSubText,
                    ),
                  );
                }),
              ),
            ),
            // Data Rows
            ...rows.map((row) {
              return Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: kBorderColor.withOpacity(0.3)),
                  ),
                ),
                child: Row(
                  children: List.generate(row.length, (index) {
                    final double width =
                        columnWidths != null && columnWidths!.length > index
                        ? columnWidths![index]
                        : 100.0;
                    return Container(
                      width: width,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                      alignment: Alignment.centerLeft,
                      child: row[index],
                    );
                  }),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
