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

class ManageStaffScreen extends StatefulWidget {
  const ManageStaffScreen({super.key});

  @override
  State<ManageStaffScreen> createState() => _ManageStaffScreenState();
}

class _ManageStaffScreenState extends State<ManageStaffScreen> {
  final List<Map<String, String>> staff = [
    {
      "id": "1",
      "name": "Dr. Sarah Ahmed",
      "role": "Consultant Dermatologist",
      "email": "sarah.ahmed@example.com",
      "phone": "+92 300 9876543",
    },
    {
      "id": "2",
      "name": "Ali Raza",
      "role": "Clinic Receptionist",
      "email": "ali.raza@example.com",
      "phone": "+92 333 4567890",
    },
  ];

  final List<String> roles = [
    '- Select role -',
    'Consultant Dermatologist',
    'Dentist',
    'Assistant Doctor',
    'Nurse',
    'Clinic Receptionist',
  ];

  void _showAddEditDialog({Map<String, String>? staffToEdit}) {
    final isEditing = staffToEdit != null;
    final nameController = TextEditingController(text: isEditing ? staffToEdit['name'] : '');
    final emailController = TextEditingController(text: isEditing ? staffToEdit['email'] : '');
    final phoneController = TextEditingController(text: isEditing ? staffToEdit['phone'] : '');
    String selectedRole = isEditing && roles.contains(staffToEdit['role'])
        ? staffToEdit['role']!
        : '- Select role -';

    Get.dialog(
      StatefulBuilder(
        builder: (context, setDialogState) {
          return SettingsDialogFrame(
            title: isEditing ? "Edit staff member" : "Add staff member",
            onClose: () => Get.back(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextWidget(
                  text: "Add clinical or non-clinical team members to help manage bookings and patients.",
                  size: 13,
                  color: kSubText,
                  paddingBottom: 16,
                ),
                CustomTextField(
                  isExpanded: true,
                  labelText: "Full Name",
                  hintText: "e.g. Dr. Jane Doe",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: nameController,
                  bottom: 16,
                ),
                CustomTextField(
                  isExpanded: true,
                  labelText: "Email Address",
                  hintText: "e.g. jane.doe@example.com",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: emailController,
                  bottom: 16,
                ),
                CustomTextField(
                  isExpanded: true,
                  labelText: "Phone Number",
                  hintText: "e.g. +92 300 1234567",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: phoneController,
                  bottom: 16,
                ),
                CustomDropDown2(
                  labelText: "Role & Permission",
                  hint: "- Select role -",
                  items: roles,
                  selectedValue: selectedRole,
                  onChanged: (val) {
                    setDialogState(() {
                      selectedRole = val;
                    });
                  },
                  marginBottom: 16,
                ),
                const Gap(10),
                MyButton(
                  buttonText: isEditing ? "Save changes" : "Add staff",
                  backgroundColor: kPrimaryColor,
                  fontColor: kWhite,
                  radius: 8,
                  onTap: () {
                    if (nameController.text.trim().isEmpty || emailController.text.trim().isEmpty) {
                      Get.snackbar(
                        "Validation Error",
                        "Please fill in all required details.",
                        backgroundColor: Colors.orange,
                        colorText: kWhite,
                        margin: const EdgeInsets.all(16),
                      );
                      return;
                    }
                    if (selectedRole == '- Select role -') {
                      Get.snackbar(
                        "Validation Error",
                        "Please select a role.",
                        backgroundColor: Colors.orange,
                        colorText: kWhite,
                        margin: const EdgeInsets.all(16),
                      );
                      return;
                    }

                    setState(() {
                      if (isEditing) {
                        staffToEdit['name'] = nameController.text.trim();
                        staffToEdit['email'] = emailController.text.trim();
                        staffToEdit['phone'] = phoneController.text.trim();
                        staffToEdit['role'] = selectedRole;
                      } else {
                        staff.add({
                          "id": DateTime.now().millisecondsSinceEpoch.toString(),
                          "name": nameController.text.trim(),
                          "email": emailController.text.trim(),
                          "phone": phoneController.text.trim(),
                          "role": selectedRole,
                        });
                      }
                    });

                    Get.back();
                    Get.snackbar(
                      isEditing ? "Staff Member Updated" : "Staff Member Added",
                      "The details have been saved successfully.",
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

  void _confirmDelete(Map<String, String> member) {
    Get.dialog(
      AlertDialog(
        backgroundColor: kWhite,
        surfaceTintColor: kWhite,
        title: TextWidget(
          text: "Remove Staff Member",
          size: 16,
          weight: FontWeight.w700,
          color: kBlack,
        ),
        content: TextWidget(
          text: "Are you sure you want to remove '${member['name']}'? They will no longer have access.",
          size: 13,
          color: kSubText,
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: TextWidget(text: "Cancel", size: 13, color: kBlack, weight: FontWeight.w600),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kredColor,
              surfaceTintColor: kredColor,
            ),
            onPressed: () {
              setState(() {
                staff.remove(member);
              });
              Get.back();
              Get.snackbar(
                "Staff Removed",
                "The staff member has been removed.",
                backgroundColor: kredColor,
                colorText: kWhite,
                margin: const EdgeInsets.all(16),
              );
            },
            child: const TextWidget(text: "Remove", size: 13, color: kWhite, weight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kbackground,
      appBar: const CustomAppBarSimpleGreen(title: "Manage Staff"),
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
                        text: "Clinic Staff & Roles",
                        size: 15,
                        weight: FontWeight.w700,
                        color: kBlack,
                      ),
                      const Gap(2),
                      TextWidget(
                        text: "Manage accounts, permissions, and details for your team.",
                        size: 11,
                        color: kSubText,
                      ),
                    ],
                  ),
                ),
                Bounce(
                  onTap: () => _showAddEditDialog(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: kPrimaryColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.add, color: kWhite, size: 16),
                        Gap(4),
                        TextWidget(
                          text: "Add Staff",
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

          if (staff.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 40),
                child: Column(
                  children: [
                    Icon(Icons.people_outline, size: 48, color: kSubText.withOpacity(0.5)),
                    const Gap(12),
                    TextWidget(
                      text: "No staff members found. Add one above.",
                      size: 13,
                      color: kSubText,
                      weight: FontWeight.w500,
                    ),
                  ],
                ),
              ),
            )
          else
            ...staff.map((member) {
              return SettingsCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 44,
                      width: 44,
                      decoration: BoxDecoration(
                        color: kPrimaryColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: TextWidget(
                        text: member['name']!.split(' ').last.substring(0, 1).toUpperCase(),
                        size: 16,
                        weight: FontWeight.w700,
                        color: kPrimaryColor,
                      ),
                    ),
                    const Gap(16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextWidget(
                            text: member['name'] ?? '',
                            size: 14,
                            weight: FontWeight.w700,
                            color: kBlack,
                          ),
                          const Gap(3),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: kPrimaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: TextWidget(
                              text: member['role'] ?? '',
                              size: 10,
                              color: kPrimaryColor,
                              weight: FontWeight.w600,
                            ),
                          ),
                          const Gap(6),
                          Row(
                            children: [
                              const Icon(Icons.email_outlined, size: 12, color: kSubText),
                              const Gap(4),
                              TextWidget(
                                text: member['email'] ?? '',
                                size: 11,
                                color: kSubText,
                              ),
                            ],
                          ),
                          const Gap(3),
                          Row(
                            children: [
                              const Icon(Icons.phone_outlined, size: 12, color: kSubText),
                              const Gap(4),
                              TextWidget(
                                text: member['phone'] ?? '',
                                size: 11,
                                color: kSubText,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Gap(8),
                    // Actions
                    Column(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: kPrimaryColor, size: 20),
                          onPressed: () => _showAddEditDialog(staffToEdit: member),
                          constraints: const BoxConstraints(),
                          padding: const EdgeInsets.all(6),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, color: kredColor, size: 20),
                          onPressed: () => _confirmDelete(member),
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
