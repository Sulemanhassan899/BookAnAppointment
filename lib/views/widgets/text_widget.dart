// ignore_for_file: unnecessary_string_interpolations

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'package:appointment_booking/constants/all_colors.dart';

// ignore: must_be_immutable
class TextWidget extends StatelessWidget {
  // ignore: prefer_typing_uninitialized_variables
  final String text;
  final String? fontFamily;
  final TextAlign? textAlign;
  final TextDecoration decoration;
  final FontWeight? weight;
  final TextOverflow? textOverflow;
  final Color? color;
  final FontStyle? fontStyle;
  final VoidCallback? onTap;
  final Color decorationColor; // Add this

  final int? maxLines;
  final double? size;
  final double? lineHeight;
  final double? paddingTop;
  final double? paddingLeft;
  final double? paddingRight;
  final double? paddingBottom;
  final double? letterSpacing;
  final List<Shadow>? shadows;

  const TextWidget({
    super.key,
    required this.text,
    this.size,
    this.lineHeight,
    this.maxLines = 100,
    this.decoration = TextDecoration.none,
    this.color,
    this.letterSpacing,
    this.weight = FontWeight.w400,
    this.textAlign,
    this.textOverflow,
    this.fontFamily,
    this.decorationColor = kTransperentColor, // Default to transparent

    this.paddingTop = 0,
    this.paddingRight = 0,
    this.paddingLeft = 0,
    this.paddingBottom = 0,
    this.onTap,
    this.fontStyle,
    this.shadows,
  });

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: [FadeEffect(duration: Duration(milliseconds: 500))],
      child: Padding(
        padding: EdgeInsets.only(
          top: paddingTop!,
          left: paddingLeft!,
          right: paddingRight!,
          bottom: paddingBottom!,
        ),
        child: GestureDetector(
          onTap: onTap,
          child: Text(
            "$text",
            style: TextStyle(
              fontSize: size,
              color: color ?? kBlack,
              fontWeight: weight,
              decoration: decoration,
              decorationColor: decorationColor, // Apply the color here
              shadows: shadows,
              fontFamily: fontFamily,
              height: lineHeight ?? 1.5,
              fontStyle: fontStyle,
              letterSpacing: 0,
            ),
            textAlign: textAlign,
            maxLines: maxLines,
            overflow: textOverflow,
          ),
        ),
      ),
    );
  }
}

class MyGradeintText extends StatelessWidget {
  final String text;
  final String? fontFamily;
  final TextAlign? textAlign;
  final TextDecoration decoration;
  final FontWeight? weight;
  final TextOverflow? textOverflow;
  final Color? color;
  final FontStyle? fontStyle;
  final VoidCallback? onTap;
  final Color? decorationColor; // Add this

  List<Shadow>? shadow;
  final int? maxLines;
  final Paint? paint;
  final double? size;
  final double? lineHeight;
  final double? paddingTop;
  final double? paddingLeft;
  final double? paddingRight;
  final double? paddingBottom;
  final double? letterSpacing;

  MyGradeintText({
    super.key,
    required this.text,
    this.size,
    this.lineHeight,
    this.maxLines = 100,
    this.decoration = TextDecoration.none,
    this.color,
    this.paint,
    this.letterSpacing,
    this.weight = FontWeight.w400,
    this.textAlign,
    this.textOverflow,
    this.fontFamily,
    this.paddingTop = 0,
    this.paddingRight = 0,
    this.paddingLeft = 0,
    this.paddingBottom = 0,
    this.onTap,
    this.shadow,
    this.fontStyle,
    this.decorationColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: GradientText(
        gradientType: GradientType.linear,
        colors: [
          Color(0xFFBF1B96), // Left
          Color(0xFFFF135B), // Middle
          Color(0xFFFCBB2D), // Right
        ],
        stops: [0.0, 0.5, 1.0], // Left, Middle, Right

        "$text",
        style: TextStyle(
          foreground: paint,
          shadows: shadow,
          fontSize: size,
          color: color ?? kWhite,
          fontWeight: weight,
          decoration: decoration,
          decorationColor: decorationColor, // Apply the color here
          // fontFamily: fontFamily ?? AppFonts.Poppins,
          height: lineHeight ?? 1.5,
          fontStyle: fontStyle,
          letterSpacing: 0,
        ),
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: textOverflow,
      ),
    );
  }
}
