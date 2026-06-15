// import 'package:dropdown_button2/dropdown_button2.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
// import 'package:appointment_booking/constants/all_colors.dart';
// import 'package:appointment_booking/views/widgets/custom_animated_row.dart';
// import 'package:appointment_booking/views/widgets/text_widget.dart';

// class CustomDropDown extends StatelessWidget {
//   const CustomDropDown({
//     super.key,
//     required this.hint,
//     required this.items,
//     required this.selectedValue,
//     required this.onChanged,
//     this.bgColor,
//     this.marginBottom,
//     this.width,
//     this.labelText,
//   });

//   final List<dynamic>? items;
//   final String selectedValue;
//   final ValueChanged<dynamic>? onChanged;
//   final String hint;
//   final String? labelText;
//   final Color? bgColor;
//   final double? marginBottom, width;

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: marginBottom ?? 16),
//       child: Animate(
//         effects: [
//           MoveEffect(
//             duration: Duration(milliseconds: 500),
//             begin: const Offset(20, 0),
//           ),
//         ],
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             if (labelText != null)
//               Animate(
//                 effects: [
//                   MoveEffect(
//                     duration: Duration(milliseconds: 500),
//                     begin: const Offset(20, 0),
//                   ),
//                 ],
//                 child: TextWidget(
//                   paddingBottom: 10,
//                   text: labelText!,
//                   size: 16,
//                   textAlign: TextAlign.start,
//                   weight: FontWeight.w600,
//                 ),
//               ),
//             Animate(
//               effects: [
//                 MoveEffect(
//                   duration: Duration(milliseconds: 500),
//                   begin: const Offset(20, 0),
//                 ),
//               ],
//               child: DropdownButtonHideUnderline(
//                 child: DropdownButton2(
//                   items: items!
//                       .map(
//                         (item) => DropdownItem<dynamic>(
//                           child: TextWidget(
//                             text: item.toString(),
//                             size: 9,
//                             color: kBlack,
//                             weight: FontWeight.w600,
//                           ),
//                         ),
//                       )
//                       .toList(),

//                   /// 🔧 FIX: map index → actual value
//                   onChanged: (index) {
//                     if (index != null) {
//                       onChanged?.call(items![index]);
//                     }
//                   },

//                   hint: TextWidget(
//                     text: hint,
//                     size: 12,
//                     color: kBlack,
//                     textAlign: TextAlign.start,
//                     weight: FontWeight.w500,
//                   ),
//                   iconStyleData: const IconStyleData(icon: SizedBox()),
//                   isDense: true,
//                   isExpanded: true,
//                   customButton: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 6),
//                     height: 48,
//                     decoration: BoxDecoration(
//                       color: kWhite,
//                       border: Border.all(color: kBorderColor),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: AnimatedRow(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         TextWidget(
//                           text: selectedValue == hint ? hint : selectedValue,
//                           size: 9,
//                           color: kBlack,
//                           weight: FontWeight.w600,
//                         ),
//                         Icon(Icons.arrow_drop_down, color: kBlack),
//                       ],
//                     ),
//                   ),
//                   dropdownStyleData: DropdownStyleData(
//                     elevation: 6,
//                     maxHeight: 300,
//                     offset: const Offset(0, -5),
//                     decoration: BoxDecoration(
//                       border: Border.all(color: kBorderColor),
//                       borderRadius: BorderRadius.circular(10),
//                       color: kWhite,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class CustomDropDown2 extends StatelessWidget {
//   const CustomDropDown2({
//     super.key,
//     required this.hint,
//     required this.items,
//     required this.selectedValue,
//     required this.onChanged,
//     this.bgColor,
//     this.marginBottom,
//     this.width,
//     this.labelText,
//     this.textSize,
//     this.textColor,
//     this.textWeight,
//     this.icon,
//     this.iconSize,
//     this.iconColor,
//   });

//   final List<dynamic>? items;
//   final String selectedValue;
//   final ValueChanged<dynamic>? onChanged;
//   final String hint;
//   final String? labelText;
//   final Color? bgColor;
//   final double? marginBottom, width;
//   final double? textSize, iconSize;
//   final Color? textColor, iconColor;
//   final FontWeight? textWeight;
//   final Widget? icon;

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: marginBottom ?? 16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           if (labelText != null)
//             TextWidget(
//               paddingBottom: 10,
//               text: labelText!,
//               size: 14,
//               textAlign: TextAlign.start,
//               weight: FontWeight.w400,
//             ),
//           DropdownButtonHideUnderline(
//             child: DropdownButton2(
//               items: items!
//                   .map(
//                     (item) => DropdownItem<dynamic>(
//                       child: TextWidget(
//                         text: item.toString(),
//                         size: textSize ?? 12,
//                         color: textColor ?? kBlack,
//                         weight: textWeight ?? FontWeight.w600,
//                       ),
//                     ),
//                   )
//                   .toList(),

//               /// 🔧 FIX
//               onChanged: (index) {
//                 if (index != null) {
//                   onChanged?.call(items![index]);
//                 }
//               },

//               hint: TextWidget(
//                 text: hint,
//                 size: textSize ?? 12,
//                 color: textColor ?? kBlack,
//                 textAlign: TextAlign.start,
//                 weight: textWeight ?? FontWeight.w500,
//               ),
//               iconStyleData: IconStyleData(
//                 icon:
//                     icon ??
//                     Icon(
//                       Icons.arrow_drop_down,
//                       size: iconSize ?? 24,
//                       color: iconColor ?? kBlack,
//                     ),
//               ),
//               isDense: true,
//               isExpanded: true,
//               customButton: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 6),
//                 height: 48,
//                 decoration: BoxDecoration(
//                   color: bgColor ?? kWhite,
//                   border: Border.all(color: kBorderColor),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     TextWidget(
//                       text: selectedValue == hint ? hint : selectedValue,
//                       size: textSize ?? 12,
//                       paddingLeft: 4,
//                       color: textColor ?? kBlack,
//                       weight: textWeight ?? FontWeight.w600,
//                     ),
//                     icon ??
//                         Icon(
//                           Icons.arrow_drop_down,
//                           size: iconSize ?? 24,
//                           color: iconColor ?? kBlack,
//                         ),
//                   ],
//                 ),
//               ),
//               dropdownStyleData: DropdownStyleData(
//                 elevation: 6,
//                 maxHeight: 300,
//                 offset: const Offset(0, -5),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: kBorderColor),
//                   borderRadius: BorderRadius.circular(10),
//                   color: kWhite,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/custom_animated_row.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

class CustomDropDown extends StatelessWidget {
  const CustomDropDown({
    super.key,
    required this.hint,
    required this.items,
    required this.selectedValue,
    required this.onChanged,
    this.bgColor,
    this.marginBottom,
    this.width,
    this.labelText,
  });

  final List<dynamic>? items;
  final String selectedValue;
  final ValueChanged<dynamic>? onChanged;
  final String hint;
  final String? labelText;
  final Color? bgColor;
  final double? marginBottom, width;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: marginBottom ?? 16),
      child: Animate(
        effects: [
          MoveEffect(
            duration: Duration(milliseconds: 500),
            begin: const Offset(20, 0),
          ),
        ],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (labelText != null)
              Animate(
                effects: [
                  MoveEffect(
                    duration: Duration(milliseconds: 500),
                    begin: const Offset(20, 0),
                  ),
                ],
                child: TextWidget(
                  paddingBottom: 10,
                  text: labelText!,
                  size: 16,
                  textAlign: TextAlign.start,
                  weight: FontWeight.w600,
                ),
              ),
            Animate(
              effects: [
                MoveEffect(
                  duration: Duration(milliseconds: 500),
                  begin: const Offset(20, 0),
                ),
              ],
              child: DropdownButtonHideUnderline(
                child: DropdownButton2(
                  items: items!
                      .map(
                        (item) => DropdownItem<dynamic>(
                          child: TextWidget(
                            text: item.toString(),
                            size: 9,
                            color: kBlack,
                            weight: FontWeight.w600,
                          ),
                        ),
                      )
                      .toList(),

                  /// 🔧 FIX: map index → actual value
                  onChanged: (index) {
                    if (index != null) {
                      onChanged?.call(items![index]);
                    }
                  },

                  hint: TextWidget(
                    text: hint,
                    size: 12,
                    color: kBlack,
                    textAlign: TextAlign.start,
                    weight: FontWeight.w500,
                  ),
                  iconStyleData: const IconStyleData(icon: SizedBox()),
                  isDense: true,
                  isExpanded: true,
                  customButton: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    height: 48,
                    decoration: BoxDecoration(
                      color: kWhite,
                      border: Border.all(color: kBorderColor),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: AnimatedRow(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextWidget(
                          text: selectedValue == hint ? hint : selectedValue,
                          size: 9,
                          color: kBlack,
                          weight: FontWeight.w600,
                        ),
                        Icon(Icons.arrow_drop_down, color: kBlack),
                      ],
                    ),
                  ),
                  dropdownStyleData: DropdownStyleData(
                    elevation: 6,
                    maxHeight: 300,
                    offset: const Offset(0, -5),
                    decoration: BoxDecoration(
                      border: Border.all(color: kBorderColor),
                      borderRadius: BorderRadius.circular(10),
                      color: kWhite,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomDropDown2 extends StatelessWidget {
  const CustomDropDown2({
    super.key,
    required this.hint,
    required this.items,
    required this.selectedValue,
    required this.onChanged,
    this.bgColor,
    this.marginBottom,
    this.width,
    this.labelText,
    this.textSize,
    this.textColor,
    this.textWeight,
    this.icon,
    this.iconSize,
    this.iconColor,
  });

  final List<dynamic>? items;
  final String selectedValue;
  final ValueChanged<dynamic>? onChanged;
  final String hint;
  final String? labelText;
  final Color? bgColor;
  final double? marginBottom, width;
  final double? textSize, iconSize;
  final Color? textColor, iconColor;
  final FontWeight? textWeight;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: marginBottom ?? 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (labelText != null)
            TextWidget(
              paddingBottom: 10,
              text: labelText!,
              size: 14,
              textAlign: TextAlign.start,
              weight: FontWeight.w400,
            ),
          DropdownButtonHideUnderline(
            child: DropdownButton2(
              items: items!
                  .map(
                    (item) => DropdownItem<dynamic>(
                      value: item, // ✅ FIX: set value so actual item is passed
                      child: TextWidget(
                        text: item.toString(),
                        size: textSize ?? 12,
                        color: textColor ?? kBlack,
                        weight: textWeight ?? FontWeight.w600,
                      ),
                    ),
                  )
                  .toList(),

              // ✅ FIX: value is now the actual item, no index lookup needed
              onChanged: (value) {
                if (value != null) {
                  onChanged?.call(value);
                }
              },

              hint: TextWidget(
                text: hint,
                size: textSize ?? 12,
                color: textColor ?? kBlack,
                textAlign: TextAlign.start,
                weight: textWeight ?? FontWeight.w500,
              ),
              iconStyleData: IconStyleData(
                icon:
                    icon ??
                    Icon(
                      Icons.arrow_drop_down,
                      size: iconSize ?? 24,
                      color: iconColor ?? kBlack,
                    ),
              ),
              isDense: true,
              isExpanded: true,
              customButton: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                height: 48,
                decoration: BoxDecoration(
                  color: bgColor ?? kWhite,
                  border: Border.all(color: kBorderColor),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextWidget(
                      text: selectedValue == hint ? hint : selectedValue,
                      size: textSize ?? 12,
                      paddingLeft: 4,
                      color: textColor ?? kBlack,
                      weight: textWeight ?? FontWeight.w600,
                    ),
                    icon ??
                        Icon(
                          Icons.arrow_drop_down,
                          size: iconSize ?? 24,
                          color: iconColor ?? kBlack,
                        ),
                  ],
                ),
              ),
              dropdownStyleData: DropdownStyleData(
                elevation: 6,
                maxHeight: 300,
                offset: const Offset(0, -5),
                decoration: BoxDecoration(
                  border: Border.all(color: kBorderColor),
                  borderRadius: BorderRadius.circular(10),
                  color: kWhite,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
