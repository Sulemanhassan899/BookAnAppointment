import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/custom_animated_row.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

// class MyButton extends StatelessWidget {
//   const MyButton({
//     super.key,
//     required this.onTap,
//     required this.buttonText,
//     this.height = 50,
//     this.width,
//     this.backgroundColor,
//     this.fontColor,
//     this.fontSize,
//     this.customChild,
//     this.outlineColor = kBorderColor,
//     this.radius = 12,
//     this.svgIcon,
//     this.haveSvg = false,
//     this.choiceIcon,
//     this.choiceIconRight,
//     this.isleft = false,
//     this.isRight = false,
//     this.mhoriz = 0,
//     this.hasicon = false,
//     this.hasshadow = false,
//     this.mBottom = 0,
//     this.hasgrad = false,
//     this.isactive = true,
//     this.mTop = 0,
//     this.fontWeight,
//     this.hasiconRight = false,
//   });

//   final String buttonText;
//   final VoidCallback onTap;
//   final double? height;
//   final Widget? customChild; // Added
//   final double? width;
//   final double radius;
//   final double? fontSize;
//   final Color outlineColor;
//   final bool hasicon,
//       hasiconRight,
//       isRight,
//       isleft,
//       hasshadow,
//       hasgrad,
//       isactive;
//   final Color? backgroundColor, fontColor;
//   final String? svgIcon, choiceIcon, choiceIconRight;
//   final bool haveSvg;
//   final double mTop, mBottom, mhoriz;
//   final FontWeight? fontWeight;

//   @override
//   Widget build(BuildContext context) {
//     return Animate(
//       effects: const [
//         FadeEffect(duration: Duration(milliseconds: 1000)),
//         MoveEffect(curve: Curves.fastLinearToSlowEaseIn),
//       ],
//       child: Bounce(
//         duration: Duration(milliseconds: isactive ? 100 : 0),
//         onTap: onTap,
//         child: Container(
//           margin: EdgeInsets.only(
//             top: mTop,
//             bottom: mBottom,
//             left: mhoriz,
//             right: mhoriz,
//           ),
//           height: height,
//           width: width,
//           decoration: BoxDecoration(
//             color: isactive
//                 ? backgroundColor ?? kPrimaryColor
//                 : backgroundColor ?? const Color(0xff0E1A34).withOpacity(0.35),

//             borderRadius: BorderRadius.circular(radius),
//             border: Border.all(color: outlineColor),
//           ),
//           child: Material(
//             color: Colors.transparent,
//             child: customChild != null
//                 ? customChild!
//                 : AnimatedRow(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       if (hasicon)
//                         Padding(
//                           padding: isleft
//                               ? const EdgeInsets.only(left: 20.0)
//                               : const EdgeInsets.only(right: 0),
//                           child: CommonImageView(
//                             imagePath: choiceIcon,
//                             height: 20,
//                           ),
//                         ),
//                       TextWidget(
//                         paddingLeft: hasicon ? 10 : 0,
//                         text: buttonText,
//                         size: fontSize ?? 16,

//                         letterSpacing: 0.5,
//                         color: fontColor ?? kWhite,
//                         weight: fontWeight ?? FontWeight.w500,
//                       ),
//                       if (hasiconRight)
//                         Padding(
//                           padding: isRight
//                               ? const EdgeInsets.only(left: 10.0)
//                               : const EdgeInsets.only(right: 0),
//                           child: CommonImageView(
//                             imagePath: choiceIconRight,
//                             height: 20,
//                           ),
//                         ),
//                     ],
//                   ),
//           ),
//         ),
//       ),
//     );
//   }
// }

class MyButton extends StatelessWidget {
  const MyButton({
    super.key,
    required this.onTap,
    required this.buttonText,
    this.height = 50,
    this.width,
    this.backgroundColor,
    this.fontColor,
    this.fontSize,
    this.customChild,
    this.outlineColor = kBorderColor,
    this.radius = 12,
    this.svgIcon,
    this.haveSvg = false,
    this.choiceIcon,
    this.choiceIconRight,
    this.isleft = false,
    this.isRight = false,
    this.mhoriz = 0,
    this.hasicon = false,
    this.hasshadow = false,
    this.mBottom = 0,
    this.hasgrad = false,
    this.isactive = true,
    this.mTop = 0,
    this.fontWeight,
    this.hasiconRight = false,

    // ✅ NEW (ADDED — no breaking change)
    this.leftWidget,
    this.rightWidget,
  });

  final String buttonText;
  final VoidCallback onTap;
  final double? height;
  final Widget? customChild;
  final double? width;
  final double radius;
  final double? fontSize;
  final Color outlineColor;

  final bool hasicon,
      hasiconRight,
      isRight,
      isleft,
      hasshadow,
      hasgrad,
      isactive;

  final Color? backgroundColor, fontColor;
  final String? svgIcon, choiceIcon, choiceIconRight;
  final bool haveSvg;
  final double mTop, mBottom, mhoriz;
  final FontWeight? fontWeight;

  // ✅ NEW (Widget support)
  final Widget? leftWidget;
  final Widget? rightWidget;

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: const [
        FadeEffect(duration: Duration(milliseconds: 1000)),
        MoveEffect(curve: Curves.fastLinearToSlowEaseIn),
      ],
      child: Bounce(
        duration: Duration(milliseconds: isactive ? 100 : 0),
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.only(
            top: mTop,
            bottom: mBottom,
            left: mhoriz,
            right: mhoriz,
          ),
          height: height,
          width: width,
          decoration: BoxDecoration(
            color: isactive
                ? backgroundColor ?? kPrimaryColor
                : backgroundColor ??
                    const Color(0xff0E1A34).withOpacity(0.35),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: outlineColor),
          ),
          child: Material(
            color: Colors.transparent,
            child: customChild != null
                ? customChild!
                : AnimatedRow(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // ✅ LEFT ICON (FIXED)
                      if (hasicon)
                        Padding(
                          padding: isleft
                              ? const EdgeInsets.only(left: 20.0)
                              : const EdgeInsets.only(right: 0),
                          child: leftWidget ??
                              (choiceIcon != null
                                  ? CommonImageView(
                                      imagePath: choiceIcon,
                                      height: 20,
                                    )
                                  : const SizedBox()),
                        ),

                      TextWidget(
                        paddingLeft: hasicon ? 10 : 0,
                        text: buttonText,
                        size: fontSize ?? 16,
                        letterSpacing: 0.5,
                        color: fontColor ?? kWhite,
                        weight: fontWeight ?? FontWeight.w500,
                      ),

                      // ✅ RIGHT ICON (FIXED)
                      if (hasiconRight)
                        Padding(
                          padding: isRight
                              ? const EdgeInsets.only(left: 10.0)
                              : const EdgeInsets.only(right: 0),
                          child: rightWidget ??
                              (choiceIconRight != null
                                  ? CommonImageView(
                                      imagePath: choiceIconRight,
                                      height: 20,
                                    )
                                  : const SizedBox()),
                        ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class MyBorderButton extends StatelessWidget {
  MyBorderButton({
    super.key,
    required this.onTap,
    required this.buttonText,
    this.height = 48,
    this.width,
    this.backgroundColor,
    this.fontColor,
    this.fontSize = 16,
    this.outlineColor,
    this.radius = 7,
    this.haveSvg = false,
    this.isleft = false,
    this.mhoriz = 0,
    this.child,
    this.hasicon = false,
    this.hasshadow = false,
    this.mBottom = 0,
    this.hasgrad = false,
    this.isactive = true,
    this.mTop = 0,
    this.fontWeight = FontWeight.w400,
    this.svgIcon,
    this.choiceIcon,
    this.rightpadding,
    this.fontFamily,
  });

  final String buttonText;
  final VoidCallback onTap;
  final double? height;
  final double? width;
  final String? svgIcon, choiceIcon;
  final double? rightpadding;
  final double radius;
  final double fontSize;
  final Color? outlineColor;
  final bool hasicon, isleft, hasshadow, hasgrad, isactive;
  final Color? backgroundColor, fontColor;
  final bool haveSvg;
  final double mTop, mBottom, mhoriz;
  final FontWeight fontWeight;
  final String? fontFamily;

  FontWeight? weight;
  Widget? child;
  Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Bounce(
      duration: Duration(milliseconds: isactive ? 100 : 0),
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(
          top: mTop,
          bottom: mBottom,
          left: mhoriz,
          right: mhoriz,
        ),
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: isactive
              ? backgroundColor ?? kTransperentColor
              : backgroundColor ?? Color(0xff0E1A34).withOpacity(0.35),
          border: Border.all(color: outlineColor ?? kBorderColor),
          borderRadius: BorderRadius.circular(radius),
        ),
        child: Material(
          color: Colors.transparent,
          child: AnimatedRow(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (hasicon)
                Padding(
                  padding: isleft
                      ? const EdgeInsets.only(left: 0.0)
                      : const EdgeInsets.only(right: 10),
                  child: CommonImageView(imagePath: choiceIcon, height: 16),
                ),
              TextWidget(
                paddingLeft: hasicon ? 10 : 0,
                text: buttonText,
                // fontFamily: fontFamily ?? AppFonts.Poppins,
                size: 16,
                paddingRight: rightpadding ?? 0,
                letterSpacing: 0.5,
                color: fontColor ?? kWhite,
                weight: fontWeight,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class MyBorderButtonwithWidth extends StatelessWidget {
  MyBorderButtonwithWidth({
    super.key,
    required this.buttonText,
    required this.onTap,
    this.isactive = true,
    this.height = 48,
    this.Width,
    this.textSize,
    this.weight,
    this.child,
    this.radius,
    this.textColor,
    this.bgColor,
    this.kcontainerbgColor,
    this.fontFamily,
    this.customChild,
  });

  final String? fontFamily;

  final String buttonText;
  final VoidCallback onTap;
  double? height, Width, textSize;
  FontWeight? weight;
  final Widget? customChild; // Added
  Widget? child;
  double? radius;
  bool isactive;

  Color? bgColor, kcontainerbgColor, textColor;
  dynamic bgGradinetColor; // Allow both Color and Gradient

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: [
        FadeEffect(duration: Duration(milliseconds: 1000)),
        MoveEffect(curve: Curves.fastLinearToSlowEaseIn),
      ],
      child: Bounce(
        duration: Duration(milliseconds: isactive ? 100 : 0),
        child: Container(
          height: height,
          width: Width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius ?? 10),
            color: kcontainerbgColor ?? Colors.transparent,
            border: Border.all(width: 1.0, color: kPrimaryColor),
          ),
          child: Material(
            color: Colors.transparent,
            child: customChild != null
                ? customChild!
                : InkWell(
                    onTap: onTap,
                    splashColor: bgColor!.withOpacity(0.1),
                    highlightColor: bgColor!.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(radius ?? 10),
                    child:
                        child ??
                        Center(
                          child: TextWidget(
                            text: buttonText,
                            size: textSize ?? 16,
                            letterSpacing: 0.5,
                            weight: weight ?? FontWeight.w500,
                            color: textColor ?? kWhite,
                            // fontFamily: fontFamily ?? AppFonts.Poppins,
                          ),
                        ),
                  ),
          ),
        ),
      ),
    );
  }
}

class AuthButtons extends StatelessWidget {
  final String img;
  final bool isactive;
  final VoidCallback? onTap;

  const AuthButtons({
    super.key,
    this.onTap,
    required this.img,
    this.isactive = true,
  });

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: [
        FadeEffect(duration: Duration(milliseconds: 1000)),
        MoveEffect(curve: Curves.fastLinearToSlowEaseIn),
      ],
      child: Bounce(
        duration: Duration(milliseconds: isactive ? 100 : 0),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: kWhite,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: kBorderColor),
          ),
          child: Center(child: CommonImageView(imagePath: img, height: 20)),
        ),
      ),
    );
  }
}

class MyGradientButton extends StatelessWidget {
  const MyGradientButton({
    super.key,
    required this.onTap,
    required this.buttonText,
    this.height = 48,
    this.width,
    this.backgroundColor,
    this.gradient,
    this.fontColor,
    this.fontSize,
    this.customChild,
    this.outlineColor = Colors.transparent,
    this.radius = 10,
    this.svgIcon,
    this.haveSvg = false,
    this.choiceIcon,
    this.isleft = false,
    this.mhoriz = 0,
    this.hasicon = false,
    this.hasshadow = false,
    this.mBottom = 0,
    this.hasgrad = false,
    this.isactive = true,
    this.mTop = 0,
    this.fontWeight,
    this.fontFamily,
  });

  final String buttonText;
  final VoidCallback onTap;
  final double? height;
  final double? width;
  final Widget? customChild; // Added
  final double radius;
  final double? fontSize;
  final Color outlineColor;
  final bool hasicon, isleft, hasshadow, hasgrad, isactive;
  final Color? backgroundColor, fontColor;
  final LinearGradient? gradient;
  final String? svgIcon, choiceIcon;
  final bool haveSvg;
  final double mTop, mBottom, mhoriz;
  final FontWeight? fontWeight;
  final String? fontFamily;

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: [
        FadeEffect(duration: Duration(milliseconds: 1000)),
        MoveEffect(curve: Curves.fastLinearToSlowEaseIn),
      ],
      child: Bounce(
        duration: Duration(milliseconds: isactive ? 100 : 0),
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.only(
            top: mTop,
            bottom: mBottom,
            left: mhoriz,
            right: mhoriz,
          ),
          height: height,
          width: width,
          decoration: BoxDecoration(
            color: hasgrad
                ? null
                : (isactive
                      ? backgroundColor ?? kPrimaryColor
                      : backgroundColor?.withOpacity(0.35) ??
                            Color(0xff0E1A34).withOpacity(0.35)),
            gradient: hasgrad ? gradient : null,
            border: Border.all(color: outlineColor),
            borderRadius: BorderRadius.circular(radius),
          ),
          child: Material(
            color: Colors.transparent,
            child: customChild != null
                ? customChild!
                : AnimatedRow(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (hasicon)
                        Padding(
                          padding: isleft
                              ? const EdgeInsets.only(left: 20.0)
                              : const EdgeInsets.only(right: 10),
                          child: CommonImageView(
                            imagePath: choiceIcon,
                            height: 16,
                          ),
                        ),
                      TextWidget(
                        paddingLeft: hasicon ? 10 : 0,
                        text: buttonText,
                        // fontFamily: fontFamily ?? AppFonts.Poppins,
                        size: fontSize ?? 16,
                        letterSpacing: 0.5,
                        color: fontColor ?? kWhite,
                        weight: fontWeight ?? FontWeight.w600,
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
