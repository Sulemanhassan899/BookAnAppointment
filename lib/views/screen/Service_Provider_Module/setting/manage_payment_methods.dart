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

class ManagePaymentMethodsScreen extends StatefulWidget {
  const ManagePaymentMethodsScreen({super.key});

  @override
  State<ManagePaymentMethodsScreen> createState() =>
      _ManagePaymentMethodsScreenState();
}

class _ManagePaymentMethodsScreenState
    extends State<ManagePaymentMethodsScreen> {
  final List<Map<String, String>> paymentMethods = [
    {
      "id": "1",
      "title": "Stripe Gateway",
      "details": "Connected account: acct_1N3xyz... (USD/PKR online payments)",
      "type": "For Patients",
    },
    {
      "id": "2",
      "title": "Cash at Clinic",
      "details": "Pay directly at reception upon check-in",
      "type": "For Patients",
    },
    {
      "id": "3",
      "title": "Bank Transfer (HBL Bank)",
      "details": "Account Name: Naveed Skin Care, A/C: 1234-567890-01",
      "type": "For Subscription",
    },
  ];

  final List<String> paymentTypes = [
    '- Select payment method -',
    'Allied Bank',
    'Askari Bank',
    'Bank Alfalah',
    'EasyPaisa',
    'Faysal Bank',
    'HBL Bank',
    'JazzCash',
    'JS Bank',
    'MCB Bank',
    'Meezan Bank',
    'RAAST ID',
    'Standard Chartered Bank',
    'United Bank',
  ];

  void _showAddEditDialog({Map<String, String>? methodToEdit}) {
    final isEditing = methodToEdit != null;
    final titleController = TextEditingController(
      text: isEditing ? methodToEdit['title'] : '',
    );
    final detailsController = TextEditingController(
      text: isEditing ? methodToEdit['details'] : '',
    );
    String selectedType = '- Select payment method -';

    Get.dialog(
      StatefulBuilder(
        builder: (context, setDialogState) {
          return SettingsDialogFrame(
            title: isEditing ? "Edit payment method" : "Add payment method",
            onClose: () => Get.back(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextWidget(
                  text:
                      "Configure payment options for patient clinic visits or for subscription payments.",
                  size: 13,
                  color: kSubText,
                  paddingBottom: 16,
                ),
                CustomDropDown2(
                  labelText: "Payment Method Type",
                  hint: "- Select Type -",
                  items: paymentTypes,
                  selectedValue: selectedType,
                  onChanged: (val) {
                    setDialogState(() {
                      selectedType = val.toString();
                    });
                  },
                  marginBottom: 16,
                ),

                CustomTextField(
                  isExpanded: true,
                  labelText: "Account Details / Instructions",
                  hintText: "Enter account number or instructions...",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: detailsController,
                  maxlines: 2,
                  bottom: 16,
                ),

                const Gap(10),
                MyButton(
                  buttonText: isEditing ? "Save changes" : "Add method",
                  backgroundColor: kPrimaryColor,
                  fontColor: kWhite,
                  radius: 8,
                  onTap: () {
                    if (selectedType == '- Select payment method -') {
                      Get.snackbar(
                        "Validation Error",
                        "Please select a payment method.",
                        backgroundColor: Colors.orange,
                        colorText: kWhite,
                        margin: const EdgeInsets.all(16),
                      );
                      return;
                    }

                    setState(() {
                      if (isEditing) {
                        methodToEdit['title'] = selectedType;
                        methodToEdit['details'] = detailsController.text.trim();
                        methodToEdit['type'] = selectedType;
                      } else {
                        paymentMethods.add({
                          "id": DateTime.now().millisecondsSinceEpoch
                              .toString(),
                          "title": selectedType, // ✅ FIXED
                          "details": detailsController.text.trim(),
                          "type": selectedType,
                        });
                      }
                    });

                    Get.back();

                    Get.snackbar(
                      isEditing ? "Method Updated" : "Method Added",
                      "The payment details have been saved successfully.",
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

  void _confirmDelete(Map<String, String> method) {
    Get.dialog(
      AlertDialog(
        backgroundColor: kWhite,
        surfaceTintColor: kWhite,
        title: TextWidget(
          text: "Delete Payment Method",
          size: 16,
          weight: FontWeight.w700,
          color: kBlack,
        ),
        content: TextWidget(
          text:
              "Are you sure you want to remove '${method['title']}'? Patients/Platform will no longer use it.",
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
                paymentMethods.remove(method);
              });
              Get.back();
              Get.snackbar(
                "Method Removed",
                "The payment method has been deleted.",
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
      appBar: const CustomAppBarSimpleGreen(title: "Payment Methods"),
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
                        text: "Configure Methods",
                        size: 15,
                        weight: FontWeight.w700,
                        color: kBlack,
                      ),
                      const Gap(2),
                      TextWidget(
                        text:
                            "Add patient payment channels or platform payment modes.",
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
                        Icon(Icons.add_card, color: kWhite, size: 14),
                        Gap(4),
                        TextWidget(
                          text: "Add Method",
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

          if (paymentMethods.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 40),
                child: Column(
                  children: [
                    Icon(
                      Icons.credit_card_off_outlined,
                      size: 48,
                      color: kSubText.withOpacity(0.5),
                    ),
                    const Gap(12),
                    TextWidget(
                      text: "No payment methods configured. Add one above.",
                      size: 13,
                      color: kSubText,
                      weight: FontWeight.w500,
                    ),
                  ],
                ),
              ),
            )
          else
            ...paymentMethods.map((method) {
              final isForPatients = method['type'] == 'For Patients';
              return SettingsCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isForPatients
                            ? kPrimaryColor.withOpacity(0.1)
                            : kOrangeColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        isForPatients ? Icons.payment : Icons.account_balance,
                        color: isForPatients ? kPrimaryColor : kOrangeColor,
                        size: 24,
                      ),
                    ),
                    const Gap(16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextWidget(
                            text: method['title'] ?? '',
                            size: 14,
                            weight: FontWeight.w700,
                            color: kBlack,
                          ),
                          const Gap(4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: isForPatients
                                  ? kPrimaryColor.withOpacity(0.1)
                                  : kOrangeColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: TextWidget(
                              text: method['type'] ?? '',
                              size: 10,
                              color: isForPatients
                                  ? kPrimaryColor
                                  : kOrangeColor,
                              weight: FontWeight.w700,
                            ),
                          ),
                          const Gap(8),
                          TextWidget(
                            text: method['details'] ?? '',
                            size: 12,
                            color: kSubText,
                            maxLines: 2,
                            textOverflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const Gap(8),
                    // Actions
                    Column(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.edit,
                            color: kPrimaryColor,
                            size: 20,
                          ),
                          onPressed: () =>
                              _showAddEditDialog(methodToEdit: method),
                          constraints: const BoxConstraints(),
                          padding: const EdgeInsets.all(6),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: kredColor,
                            size: 20,
                          ),
                          onPressed: () => _confirmDelete(method),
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
