import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:appointment_booking/constants/all_colors.dart';

// Reusable Switch Setting Item Widget
class SwitchSettingItem extends StatelessWidget {
  // Required
  final String title;
  final bool value;
  final Function(bool) onChanged;

  // Optional customizations for the Switch
  final Color? activeColor;
  final Color? activeTrackColor;
  final Color? inactiveTrackColor;
  final Color? inactiveThumbColor;
  final Color? thumbColor; // Overrides active/inactive thumb
  final WidgetStateProperty<Color>? thumbColorProperty;
  final double? thumbIconSize;
  final MaterialTapTargetSize? materialTapTargetSize;
  final DragStartBehavior? dragStartBehavior;
  final Color? titleColor;
  final double? titleFontSize;
  final FontWeight? titleFontWeight;

  const SwitchSettingItem({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.activeColor,
    this.activeTrackColor,
    this.inactiveTrackColor,
    this.inactiveThumbColor,
    this.thumbColor,
    this.thumbColorProperty,
    this.thumbIconSize,
    this.materialTapTargetSize,
    this.dragStartBehavior,
    this.titleColor,
    this.titleFontSize,
    this.titleFontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Title
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: titleFontSize ?? 16,
                  fontWeight: titleFontWeight ?? FontWeight.w500,
                  color: titleColor ?? Colors.black,
                ),
              ),
            ),

            // Switch (all properties exposed)
            Switch(
              value: value,
              onChanged: onChanged,
              activeColor: activeColor ?? kPrimaryColor,
              activeTrackColor: activeTrackColor ?? kPrimaryColor,
              inactiveTrackColor: inactiveTrackColor,
              inactiveThumbColor: inactiveThumbColor,
              thumbColor: thumbColor != null
                  ? WidgetStateProperty.all(thumbColor!)
                  : thumbColorProperty,
              materialTapTargetSize: materialTapTargetSize,
              dragStartBehavior: dragStartBehavior ?? DragStartBehavior.start,
            ),
          ],
        ),
      ),
    );
  }
}
