import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

class ServiceItemWidget extends StatelessWidget {
  final String imagePath;
  final String title;
  final Color? backgroundColor;
  final Color? textColor;
  final double? imageHeight;
  final double? fontSize;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const ServiceItemWidget({
    super.key,
    required this.imagePath,
    required this.title,
    this.backgroundColor,
    this.textColor,
    this.imageHeight,
    this.fontSize,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        padding: padding ?? const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: backgroundColor ?? kPrimaryColor.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            CommonImageView(imagePath: imagePath, height: imageHeight ?? 24),
            TextWidget(
              text: title,
              paddingTop: 4,
              color: textColor ?? kPrimaryColor,
              weight: FontWeight.w700,
              size: fontSize ?? 11,
            ),
          ],
        ),
      ),
    );
  }
}

class ServiceItemWidget2 extends StatelessWidget {
  final String imagePath;
  final String title;
  final Color? backgroundColor;
  final Color? textColor;
  final double? imageHeight;
  final double? fontSize;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const ServiceItemWidget2({
    super.key,
    required this.imagePath,
    required this.title,
    this.backgroundColor,
    this.textColor,
    this.imageHeight,
    this.fontSize,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        padding: padding ?? const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: backgroundColor ?? kPrimaryColor.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CommonImageView(imagePath: imagePath, height: imageHeight ?? 24),
            TextWidget(
              text: title,
              paddingTop: 4,
              color: textColor ?? kPrimaryColor,
              weight: FontWeight.w700,
              size: fontSize ?? 10,
            ),
          ],
        ),
      ),
    );
  }
}
