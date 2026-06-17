import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:bounce/bounce.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_appbar.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:appointment_booking/views/widgets/custom_textfield.dart';
import 'package:appointment_booking/views/widgets/custom_dropdown.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/setting/widgets/setting_widgets.dart';

class ManageAvailabilityScreen extends StatefulWidget {
  const ManageAvailabilityScreen({super.key});

  @override
  State<ManageAvailabilityScreen> createState() =>
      _ManageAvailabilityScreenState();
}

class _ManageAvailabilityScreenState extends State<ManageAvailabilityScreen> {
  final List<Map<String, String>> availability = [
    {
      "id": "1",
      "day": "Monday",
      "startTime": "09:00 AM",
      "endTime": "05:00 PM",
      "minutes": "480",
      "bookable": "12",
      "location": "Main Clinic",
    },
    {
      "id": "2",
      "day": "Wednesday",
      "startTime": "10:00 AM",
      "endTime": "02:00 PM",
      "minutes": "240",
      "bookable": "8",
      "location": "Evening Clinic - Branch B",
    },
    {
      "id": "3",
      "day": "Friday",
      "startTime": "09:00 AM",
      "endTime": "05:00 PM",
      "minutes": "480",
      "bookable": "16",
      "location": "Main Clinic",
    },
  ];

  final List<String> days = [
    '- Select Day -',
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  final List<String> locationsList = [
    '- Select Location -',
    'Main Clinic',
    'Evening Clinic - Branch B',
  ];

  void _showAddEditDialog({Map<String, String>? availabilityToEdit}) {
    final isEditing = availabilityToEdit != null;
    final startTimeController = TextEditingController(
      text: isEditing ? availabilityToEdit['startTime'] : '09:00 AM',
    );
    final endTimeController = TextEditingController(
      text: isEditing ? availabilityToEdit['endTime'] : '05:00 PM',
    );
    final minutesController = TextEditingController(
      text: isEditing ? availabilityToEdit['minutes'] ?? '60' : '60',
    );
    String selectedDay = isEditing && days.contains(availabilityToEdit['day'])
        ? availabilityToEdit['day']!
        : '- Select Day -';
    String selectedLocation =
        isEditing && locationsList.contains(availabilityToEdit['location'])
        ? availabilityToEdit['location']!
        : '- Select Location -';

    Get.dialog(
      StatefulBuilder(
        builder: (context, setDialogState) {
          return SettingsDialogFrame(
            title: isEditing ? "Edit availability" : "Add availability",
            onClose: () => Get.back(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextWidget(
                  text:
                      "Configure your working hours and select which branch location they apply to.",
                  size: 13,
                  color: kSubText,
                  paddingBottom: 16,
                ),
                CustomDropDown2(
                  labelText: "Day of the Week",
                  hint: "- Select Day -",
                  items: days,
                  selectedValue: selectedDay,
                  onChanged: (val) {
                    setDialogState(() {
                      selectedDay = val;
                    });
                  },
                  marginBottom: 16,
                ),
                CustomDropDown2(
                  labelText: "Clinic Location",
                  hint: "- Select Location -",
                  items: locationsList,
                  selectedValue: selectedLocation,
                  onChanged: (val) {
                    setDialogState(() {
                      selectedLocation = val;
                    });
                  },
                  marginBottom: 16,
                ),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        isExpanded: true,
                        labelText: "Start Time",
                        hintText: "e.g. 09:00 AM",
                        lableColor: kBlack,
                        txtColor: kBlack,
                        backgroundColor: kWhite,
                        controller: startTimeController,
                        bottom: 16,
                      ),
                    ),
                    const Gap(12),
                    Expanded(
                      child: CustomTextField(
                        isExpanded: true,
                        labelText: "End Time",
                        hintText: "e.g. 05:00 PM",
                        lableColor: kBlack,
                        txtColor: kBlack,
                        backgroundColor: kWhite,
                        controller: endTimeController,
                        bottom: 16,
                      ),
                    ),
                  ],
                ),
                CustomTextField(
                  isExpanded: true,
                  labelText: "Slot Length (minutes)",
                  hintText: "e.g. 30",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: minutesController,
                  bottom: 16,
                ),
                const Gap(10),
                MyButton(
                  buttonText: isEditing ? "Save changes" : "Add availability",
                  backgroundColor: kPrimaryColor,
                  fontColor: kWhite,
                  radius: 8,
                  onTap: () {
                    if (startTimeController.text.trim().isEmpty ||
                        endTimeController.text.trim().isEmpty) {
                      Get.snackbar(
                        "Validation Error",
                        "Please enter both start and end times.",
                        backgroundColor: Colors.orange,
                        colorText: kWhite,
                        margin: const EdgeInsets.all(16),
                      );
                      return;
                    }
                    if (selectedDay == '- Select Day -') {
                      Get.snackbar(
                        "Validation Error",
                        "Please select a day of the week.",
                        backgroundColor: Colors.orange,
                        colorText: kWhite,
                        margin: const EdgeInsets.all(16),
                      );
                      return;
                    }
                    if (selectedLocation == '- Select Location -') {
                      Get.snackbar(
                        "Validation Error",
                        "Please select a clinic location.",
                        backgroundColor: Colors.orange,
                        colorText: kWhite,
                        margin: const EdgeInsets.all(16),
                      );
                      return;
                    }

                    setState(() {
                      if (isEditing) {
                        availabilityToEdit['day'] = selectedDay;
                        availabilityToEdit['startTime'] = startTimeController
                            .text
                            .trim();
                        availabilityToEdit['endTime'] = endTimeController.text
                            .trim();
                        availabilityToEdit['location'] = selectedLocation;
                      } else {
                        availability.add({
                          "id": DateTime.now().millisecondsSinceEpoch
                              .toString(),
                          "day": selectedDay,
                          "startTime": startTimeController.text.trim(),
                          "endTime": endTimeController.text.trim(),
                          "location": selectedLocation,
                        });
                      }
                    });

                    Get.back();
                    Get.snackbar(
                      isEditing ? "Availability Updated" : "Availability Added",
                      "Your slot configurations have been saved.",
                      backgroundColor: Colors.green,
                      colorText: kWhite,
                      margin: const EdgeInsets.all(16),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _confirmDelete(Map<String, String> slot) {
    Get.dialog(
      AlertDialog(
        backgroundColor: kWhite,
        surfaceTintColor: kWhite,
        title: TextWidget(
          text: "Delete Availability Slot",
          size: 16,
          weight: FontWeight.w700,
          color: kBlack,
        ),
        content: TextWidget(
          text:
              "Are you sure you want to delete this availability slot for '${slot['day']}'?",
          size: 13,
          color: kSubText,
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: TextWidget(
              text: "Cancel",
              size: 13,
              color: kBlack,
              weight: FontWeight.w600,
            ),
          ),
          MyButton(
            buttonText: "Delete",
            backgroundColor: kredColor,
            fontColor: kWhite,
            radius: 8,
            width: 100,
            onTap: () {
              setState(() {
                availability.remove(slot);
              });
              Get.back();
              Get.snackbar(
                "Slot Deleted",
                "The availability slot has been removed.",
                backgroundColor: kredColor,
                colorText: kWhite,
                margin: const EdgeInsets.all(16),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kbackground,
      appBar: const CustomAppBarSimpleGreen(title: "Manage Availability"),
      body: AnimatedListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        children: [
          // Header with add button
          SettingsCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextWidget(
                        text: "Availability Slots",
                        size: 15,
                        weight: FontWeight.w700,
                        color: kBlack,
                      ),
                      const Gap(2),
                      TextWidget(
                        text:
                            "Configure your weekly working hours per branch clinic.",
                        size: 11,
                        color: kSubText,
                      ),
                    ],
                  ),
                ),
                Bounce(
                  onTap: () => _showAddEditDialog(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: kPrimaryColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.add, color: kWhite, size: 16),
                        Gap(4),
                        TextWidget(
                          text: "Add Slot",
                          size: 12,
                          color: kWhite,
                          weight: FontWeight.w600,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          if (availability.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 40),
                child: Column(
                  children: [
                    Icon(
                      Icons.alarm_off,
                      size: 48,
                      color: kSubText.withOpacity(0.5),
                    ),
                    const Gap(12),
                    TextWidget(
                      text: "No availability slots defined. Add one above.",
                      size: 13,
                      color: kSubText,
                      weight: FontWeight.w500,
                    ),
                  ],
                ),
              ),
            )
          else
            ...availability.map((slot) {
              return SettingsCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: kPrimaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.schedule,
                        color: kPrimaryColor,
                        size: 24,
                      ),
                    ),
                    const Gap(16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextWidget(
                            text: slot['day'] ?? '',
                            size: 16,
                            weight: FontWeight.w700,
                            color: kBlack,
                          ),
                          const Gap(4),
                          Row(
                            children: [
                              const Icon(
                                Icons.access_time,
                                size: 14,
                                color: kPrimaryColor,
                              ),
                              const Gap(4),
                              TextWidget(
                                text:
                                    "${slot['startTime']} - ${slot['endTime']}",
                                size: 14,
                                color: kBlack,
                                weight: FontWeight.w600,
                              ),
                            ],
                          ),
                          const Gap(6),
                          Row(
                            children: [
                              const Icon(
                                Icons.timer,
                                size: 14,
                                color: kSubText,
                              ),
                              const Gap(4),
                              TextWidget(
                                text:
                                    "${slot['minutes']} mins (${slot['bookable']} bookable)",
                                size: 14,
                                color: kSubText,
                                weight: FontWeight.w500,
                              ),
                            ],
                          ),
                          const Gap(6),
                          Row(
                            children: [
                              const Icon(
                                Icons.business,
                                size: 14,
                                color: kSubText,
                              ),
                              const Gap(4),
                              TextWidget(
                                text: slot['location'] ?? '',
                                size: 14,
                                color: kSubText,
                                weight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Gap(8),
                    // Actions
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.edit,
                            color: kPrimaryColor,
                            size: 24,
                          ),
                          onPressed: () =>
                              _showAddEditDialog(availabilityToEdit: slot),
                          constraints: const BoxConstraints(),
                          padding: const EdgeInsets.all(6),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: kredColor,
                            size: 24,
                          ),
                          onPressed: () => _confirmDelete(slot),
                          constraints: const BoxConstraints(),
                          padding: const EdgeInsets.all(6),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}
