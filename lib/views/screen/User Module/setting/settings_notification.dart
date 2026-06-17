import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/constants/app_sizes.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_appbar.dart';
import 'package:appointment_booking/views/widgets/customswitch2.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsNotificationScreen extends StatefulWidget {
  const SettingsNotificationScreen({super.key});

  @override
  State<SettingsNotificationScreen> createState() =>
      _SettingsNotificationScreenState();
}

class _SettingsNotificationScreenState
    extends State<SettingsNotificationScreen> {
  Map<String, bool> notificationSettings = {
    "Push Notifications": true,
    "Email Notifications": false,
  };

  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      backgroundColor: kbackground,
      appBar: CustomAppBarSimpleGreen(
        title: "Notification settings",
        showLeading: true,
      ),
      body: AnimatedListView(
        padding: AppSizes.DEFAULT,
        children: [
          ...notificationSettings.entries.map(
            (entry) => NotificationList(
              text: entry.key,
              value: entry.value,
              onChanged: (bool value) {
                setState(() {
                  notificationSettings[entry.key] = value;
                });
              },
            ),
          ),
        ],
      ),
    );
  } // Updated NotificationList Widget

  Widget NotificationList({
    required String text,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 14),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: kPrimaryColor.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextWidget(
            text: text,
            weight: FontWeight.w500,
            color: kSubText,
            size: 14,
          ),
          CustomSwitch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}
