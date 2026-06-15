import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/constants/app_fonts.dart';
import 'package:flutter/material.dart';

final ThemeData darkTheme = ThemeData(
  scaffoldBackgroundColor: kBlack,
  fontFamily: AppFonts.Manrope,
  splashColor: kPrimaryColor.withOpacity(0.10),
  highlightColor: kPrimaryColor.withOpacity(0.10),
  colorScheme: ColorScheme.fromSwatch().copyWith(
    primary: kWhite,
    secondary: kGreyColor.withOpacity(0.1),
    tertiary: kBlack,
  ),
  useMaterial3: false,
  textSelectionTheme: TextSelectionThemeData(cursorColor: kWhite),
);
