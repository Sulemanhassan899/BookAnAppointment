import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';

class CustomContainer extends StatelessWidget {
  final double? height;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Gradient? gradientBorder;
  final double? borderWidth;
  final Color? backgroundColor;
  final DecorationImage? image;
  final Color? borderColor;
  final Widget? child;
  final List<Color>? gradientBorderColors;

  const CustomContainer({
    super.key,
    this.height,
    this.width,
    this.padding,
    this.margin,
    this.gradientBorder,
    this.borderWidth,
    this.backgroundColor,
    this.image,
    this.borderColor,
    this.child,
    this.gradientBorderColors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        color: backgroundColor,
        image: image,
        border:
            (gradientBorder != null ||
                    (gradientBorderColors != null &&
                        gradientBorderColors!.length > 1))
                ? GradientBoxBorder(
                  gradient:
                      gradientBorder ??
                      LinearGradient(colors: gradientBorderColors!),
                  width: borderWidth ?? 2.0,
                )
                : (borderColor != null
                    ? Border.all(color: borderColor!, width: borderWidth ?? 2.0)
                    : null),
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }
}
