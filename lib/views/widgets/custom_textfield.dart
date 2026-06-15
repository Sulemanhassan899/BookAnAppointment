// import 'package:flutter/material.dart';
// import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
// import 'package:appointment_booking/constants/all_colors.dart';
// import 'package:appointment_booking/generated/assets.dart';

// import 'package:appointment_booking/views/widgets/text_widget.dart';

// // ignore: must_be_immutable
// class CustomTextField extends StatelessWidget {
//   TextEditingController? controller = TextEditingController();
//   final double radius;
//   final double borderRadius;
//   final Color borderColor;
//   final double borderWidth;

//   final Color focusedBorderColor;
//   final double focusedBorderWidth;
//   final Color outlineBorderColor;
//   final double outlineBorderWidth;
//   final String hintText;
//   final double hintTextFontSize;
//   final Color hintTextFontColor;
//   final bool filled;
//   final Color backgroundColor;
//   final double contentPaddingLeft;
//   final double contentPaddingRight;
//   final double contentPaddingBottom;
//   final double contentPaddingTop;
//   final double left;
//   final double right;
//   final double top;
//   final double bottom;

//   final bool obscureText;
//   final double iconScale;

//   final bool havePrefixIcon;
//   final bool haveSuffixIcon;

//   final String? labelText;
//   final bool haveLebelText;
//   final Color lableColor;
//   final Color txtColor;
//   final bool enabled;
//   final Widget? preffixWidget, suffixWidget;
//   final GestureTapCallback? onSuffixTap;
//   final VoidCallback? onTextFieldTap;
//   final bool isExpanded;
//   final bool textFieldEnable, readOnly;
//   final double height;
//   final double Width;

//   //final bool needSvgInPrefix;

//   CustomTextField({
//     super.key,
//     this.controller,
//     this.radius = 10,
//     this.enabled = true,
//     this.suffixWidget,
//     this.preffixWidget,
//     this.isExpanded = false,
//     this.onSuffixTap,
//     this.borderRadius = 0,
//     this.borderColor = kGreyColor,
//     this.borderWidth = 0,
//     this.focusedBorderColor = kGreyColor2,
//     this.focusedBorderWidth = 1,
//     this.outlineBorderColor = kGreyColor2,
//     this.outlineBorderWidth = 1,
//     this.hintText = 'Hint here',
//     this.hintTextFontColor = klightblackColor,
//     this.hintTextFontSize = 12,
//     this.filled = true,
//     this.backgroundColor = kBlack,
//     this.contentPaddingLeft = 22,
//     this.contentPaddingRight = 0,
//     this.contentPaddingBottom = 0,
//     this.contentPaddingTop = 0,
//     this.left = 0,
//     this.right = 0,
//     this.top = 0,
//     this.bottom = 0,
//     this.haveSuffixIcon = false,
//     this.obscureText = false,
//     this.iconScale = 4,
//     this.havePrefixIcon = false,
//     this.labelText,
//     this.haveLebelText = true,
//     this.lableColor = kPrimaryColor,
//     this.txtColor = kPrimaryColor,
//     this.onTextFieldTap,
//     this.textFieldEnable = true,
//     this.readOnly = false,
//     this.height = 45,
//     this.Width = 100,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(
//         left: left,
//         right: right,
//         top: top,
//         bottom: bottom,
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           (haveLebelText == true)
//               ? TextWidget(
//                   paddingBottom: 7,
//                   text: labelText ?? "label Text Here",
//                   size: 12,
//                   weight: FontWeight.w500,
//                   color: lableColor,
//                 )
//               : SizedBox(),
//           SizedBox(
//             height: height,
//             width: isExpanded ? double.infinity : Width,
//             child: TextFormField(
//               obscureText: obscureText,
//               readOnly: readOnly,
//               enableInteractiveSelection: textFieldEnable,
//               onTap: onTextFieldTap,
//               cursorColor: kPrimaryColor,
//               enabled: enabled,
//               //onChanged: onChanged,
//               style: TextStyle(color: txtColor),
//               decoration: InputDecoration(
//                 prefixIcon: (havePrefixIcon == false)
//                     ? null
//                     : SizedBox(width: 40, child: Center(child: preffixWidget)),
//                 suffixIcon: (haveSuffixIcon == false)
//                     ? null
//                     : SizedBox(width: 40, child: Center(child: suffixWidget)),
//                 filled: filled,
//                 fillColor: backgroundColor,
//                 hintText: hintText,
//                 hintStyle: TextStyle(
//                   color: hintTextFontColor,
//                   fontSize: hintTextFontSize,
//                   fontWeight: FontWeight.w500,
//                 ),
//                 border: outlineInputBorderDecoration(
//                   r: borderRadius,
//                   borderClr: borderColor,
//                   width: borderRadius,
//                 ),
//                 focusedBorder: outlineInputBorderDecoration(
//                   r: radius,
//                   borderClr: focusedBorderColor,
//                   width: focusedBorderWidth,
//                 ),
//                 enabledBorder: outlineInputBorderDecoration(
//                   r: radius,
//                   borderClr: outlineBorderColor,
//                   width: outlineBorderWidth,
//                 ),
//                 disabledBorder: outlineInputBorderDecoration(
//                   r: radius,
//                   borderClr: outlineBorderColor,
//                   width: outlineBorderWidth,
//                 ),
//                 contentPadding: EdgeInsets.only(
//                   left: contentPaddingLeft,
//                   bottom: contentPaddingBottom,
//                   top: contentPaddingTop,
//                   right: contentPaddingRight,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   OutlineInputBorder outlineInputBorderDecoration({
//     double? r,
//     Color? borderClr,
//     double? width,
//   }) {
//     return OutlineInputBorder(
//       borderRadius: BorderRadius.circular(r!),
//       borderSide: BorderSide(color: borderClr!, width: width!),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

// ignore: must_be_immutable
class CustomTextField extends StatelessWidget {
  // ✅ FIXED: was `= TextEditingController()` which ignored any passed controller
  TextEditingController? controller;

  final double radius;
  final double borderRadius;
  final Color borderColor;
  final double borderWidth;
  final Color focusedBorderColor;
  final double focusedBorderWidth;
  final Color outlineBorderColor;
  final double outlineBorderWidth;
  final String hintText;
  final double hintTextFontSize;
  final Color hintTextFontColor;
  final bool filled;
  final Color backgroundColor;
  final double contentPaddingLeft;
  final double contentPaddingRight;
  final double contentPaddingBottom;
  final double contentPaddingTop;
  final double left;
  final double right;
  final double top;
  final double bottom;
  final bool obscureText;
  final double iconScale;
  final bool havePrefixIcon;
  final bool haveSuffixIcon;
  final String? labelText;
  final bool haveLebelText;
  final Color lableColor;
  final Color txtColor;
  final bool enabled;
  final Widget? preffixWidget, suffixWidget;
  final GestureTapCallback? onSuffixTap;
  final VoidCallback? onTextFieldTap;
  final bool isExpanded;
  final bool textFieldEnable, readOnly;
  final double height;
  final double Width;

  CustomTextField({
    super.key,
    this.controller, // ✅ nullable, no default — your controller is used as-is
    this.radius = 10,
    this.enabled = true,
    this.suffixWidget,
    this.preffixWidget,
    this.isExpanded = false,
    this.onSuffixTap,
    this.borderRadius = 0,
    this.borderColor = kGreyColor,
    this.borderWidth = 0,
    this.focusedBorderColor = kGreyColor2,
    this.focusedBorderWidth = 1,
    this.outlineBorderColor = kGreyColor2,
    this.outlineBorderWidth = 1,
    this.hintText = 'Hint here',
    this.hintTextFontColor = klightblackColor,
    this.hintTextFontSize = 12,
    this.filled = true,
    this.backgroundColor = kTransperentColor,
    this.contentPaddingLeft = 22,
    this.contentPaddingRight = 0,
    this.contentPaddingBottom = 0,
    this.contentPaddingTop = 0,
    this.left = 0,
    this.right = 0,
    this.top = 0,
    this.bottom = 0,
    this.haveSuffixIcon = false,
    this.obscureText = false,
    this.iconScale = 4,
    this.havePrefixIcon = false,
    this.labelText,
    this.haveLebelText = true,
    this.lableColor = kPrimaryColor,
    this.txtColor = kPrimaryColor,
    this.onTextFieldTap,
    this.textFieldEnable = true,
    this.readOnly = false,
    this.height = 45,
    this.Width = 100,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: left,
        right: right,
        top: top,
        bottom: bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (haveLebelText)
            TextWidget(
              paddingBottom: 7,
              text: labelText ?? 'Label Text Here',
              size: 12,
              weight: FontWeight.w500,
              color: lableColor,
            ),
          SizedBox(
            height: height,
            width: isExpanded ? double.infinity : Width,
            child: TextFormField(
              controller:
                  controller, // ✅ passes your controller straight through
              obscureText: obscureText,
              readOnly: readOnly,
              enableInteractiveSelection: textFieldEnable,
              onTap: onTextFieldTap,
              cursorColor: kPrimaryColor,
              enabled: enabled,
              style: TextStyle(color: txtColor),
              decoration: InputDecoration(
                prefixIcon: havePrefixIcon
                    ? SizedBox(width: 40, child: Center(child: preffixWidget))
                    : null,
                suffixIcon: haveSuffixIcon
                    ? SizedBox(width: 40, child: Center(child: suffixWidget))
                    : null,
                filled: filled,
                fillColor: backgroundColor,
                hintText: hintText,
                hintStyle: TextStyle(
                  color: hintTextFontColor,
                  fontSize: hintTextFontSize,
                  fontWeight: FontWeight.w500,
                ),
                border: _border(borderRadius, borderColor, borderWidth),
                focusedBorder: _border(
                  radius,
                  focusedBorderColor,
                  focusedBorderWidth,
                ),
                enabledBorder: _border(
                  radius,
                  outlineBorderColor,
                  outlineBorderWidth,
                ),
                disabledBorder: _border(
                  radius,
                  outlineBorderColor,
                  outlineBorderWidth,
                ),
                contentPadding: EdgeInsets.only(
                  left: contentPaddingLeft,
                  bottom: contentPaddingBottom,
                  top: contentPaddingTop,
                  right: contentPaddingRight,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  OutlineInputBorder _border(double r, Color color, double width) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(r),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
