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

class ManageLocationsScreen extends StatefulWidget {
  const ManageLocationsScreen({super.key});

  @override
  State<ManageLocationsScreen> createState() => _ManageLocationsScreenState();
}

class _ManageLocationsScreenState extends State<ManageLocationsScreen> {
  final List<Map<String, String>> locations = [
    {
      "id": "1",
      "title": "Main Clinic",
      "address": "123 Healthcare Ave, Block C",
      "country": "Pakistan",
      "city": "Karachi",
    },
    {
      "id": "2",
      "title": "Evening Clinic - Branch B",
      "address": "456 Doctors Road, Phase 2",
      "country": "Pakistan",
      "city": "Lahore",
    },
  ];

  final List<String> cities = [
    '- Select city -',
    'Karachi',
    'Lahore',
    'Islamabad',
    'Faisalabad',
    'Peshawar',
    'Quetta',
  ];

  void _showAddEditDialog({Map<String, String>? locationToEdit}) {
    final isEditing = locationToEdit != null;
    final titleController = TextEditingController(
      text: isEditing ? locationToEdit['title'] : '',
    );
    final addressController = TextEditingController(
      text: isEditing ? locationToEdit['address'] : '',
    );
    String selectedCity = isEditing && cities.contains(locationToEdit['city'])
        ? locationToEdit['city']!
        : '- Select city -';
    String selectedCountry = "Pakistan";

    Get.dialog(
      StatefulBuilder(
        builder: (context, setDialogState) {
          return SettingsDialogFrame(
            title: isEditing ? "Edit location" : "Add location",
            onClose: () => Get.back(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextWidget(
                  text:
                      "Add a hospital, branch, or clinic site where patients can book appointments.",
                  size: 13,
                  color: kSubText,
                  paddingBottom: 16,
                ),
                CustomTextField(
                  isExpanded: true,
                  labelText: "Title",
                  hintText: "e.g. Evening clinic - Branch B",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: titleController,
                  bottom: 16,
                ),
                CustomTextField(
                  isExpanded: true,
                  labelText: "Address",
                  hintText: "Street, building, floor...",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: addressController,

                  bottom: 16,
                ),
                Row(
                  children: [
                    Expanded(
                      child: CustomDropDown2(
                        labelText: "Country",
                        hint: "Pakistan",
                        items: const ["Pakistan"],
                        selectedValue: selectedCountry,
                        onChanged: (val) {
                          setDialogState(() {
                            selectedCountry = val;
                          });
                        },
                        marginBottom: 16,
                      ),
                    ),
                    const Gap(12),
                    Expanded(
                      child: CustomDropDown2(
                        labelText: "City",
                        hint: "- Select city -",
                        items: cities,
                        selectedValue: selectedCity,
                        onChanged: (val) {
                          setDialogState(() {
                            selectedCity = val;
                          });
                        },
                        marginBottom: 16,
                      ),
                    ),
                  ],
                ),
                const Gap(10),
                MyButton(
                  buttonText: isEditing ? "Save changes" : "Add location",
                  backgroundColor: kPrimaryColor,
                  fontColor: kWhite,
                  radius: 8,
                  onTap: () {
                    if (titleController.text.trim().isEmpty ||
                        addressController.text.trim().isEmpty) {
                      Get.snackbar(
                        "Validation Error",
                        "Please fill in all details.",
                        backgroundColor: Colors.orange,
                        colorText: kWhite,
                        margin: const EdgeInsets.all(16),
                      );
                      return;
                    }
                    if (selectedCity == '- Select city -') {
                      Get.snackbar(
                        "Validation Error",
                        "Please select a city.",
                        backgroundColor: Colors.orange,
                        colorText: kWhite,
                        margin: const EdgeInsets.all(16),
                      );
                      return;
                    }

                    setState(() {
                      if (isEditing) {
                        locationToEdit['title'] = titleController.text.trim();
                        locationToEdit['address'] = addressController.text
                            .trim();
                        locationToEdit['city'] = selectedCity;
                        locationToEdit['country'] = selectedCountry;
                      } else {
                        locations.add({
                          "id": DateTime.now().millisecondsSinceEpoch
                              .toString(),
                          "title": titleController.text.trim(),
                          "address": addressController.text.trim(),
                          "city": selectedCity,
                          "country": selectedCountry,
                        });
                      }
                    });

                    Get.back();
                    Get.snackbar(
                      isEditing ? "Location Updated" : "Location Added",
                      "The location details have been saved successfully.",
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

  void _confirmDelete(Map<String, String> location) {
    Get.dialog(
      AlertDialog(
        backgroundColor: kWhite,
        surfaceTintColor: kWhite,
        title: TextWidget(
          text: "Delete Location",
          size: 16,
          weight: FontWeight.w700,
          color: kBlack,
        ),
        content: TextWidget(
          text:
              "Are you sure you want to delete '${location['title']}'? This cannot be undone.",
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
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kredColor,
              surfaceTintColor: kredColor,
            ),
            onPressed: () {
              setState(() {
                locations.remove(location);
              });
              Get.back();
              Get.snackbar(
                "Location Deleted",
                "The location has been removed.",
                backgroundColor: kredColor,
                colorText: kWhite,
                margin: const EdgeInsets.all(16),
              );
            },
            child: const TextWidget(
              text: "Delete",
              size: 13,
              color: kWhite,
              weight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kbackground,
      appBar: const CustomAppBarSimpleGreen(title: "Manage Locations"),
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
                        text: "Your Locations",
                        size: 15,
                        weight: FontWeight.w700,
                        color: kBlack,
                      ),
                      const Gap(2),
                      TextWidget(
                        text: "Add and manage branches of your clinic.",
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
                          text: "Add New",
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

          if (locations.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 40),
                child: Column(
                  children: [
                    Icon(
                      Icons.location_off,
                      size: 48,
                      color: kSubText.withOpacity(0.5),
                    ),
                    const Gap(12),
                    TextWidget(
                      text: "No locations found. Add one above.",
                      size: 13,
                      color: kSubText,
                      weight: FontWeight.w500,
                    ),
                  ],
                ),
              ),
            )
          else
            ...locations.map((loc) {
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
                        Icons.location_on,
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
                            text: loc['title'] ?? '',
                            size: 14,
                            weight: FontWeight.w700,
                            color: kBlack,
                          ),
                          const Gap(4),
                          TextWidget(
                            text: loc['address'] ?? '',
                            size: 12,
                            color: kSubText,
                            maxLines: 2,
                            textOverflow: TextOverflow.ellipsis,
                          ),
                          const Gap(4),
                          Row(
                            children: [
                              Icon(
                                Icons.apartment,
                                size: 12,
                                color: kSubText.withOpacity(0.8),
                              ),
                              const Gap(4),
                              TextWidget(
                                text: "${loc['city']}, ${loc['country']}",
                                size: 11,
                                color: kSubText,
                                weight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Gap(8),
                    // Action buttons
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.edit,
                            color: kPrimaryColor,
                            size: 24,
                          ),
                          onPressed: () =>
                              _showAddEditDialog(locationToEdit: loc),
                          constraints: const BoxConstraints(),
                          padding: const EdgeInsets.all(6),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: kredColor,
                            size: 24,
                          ),
                          onPressed: () => _confirmDelete(loc),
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
