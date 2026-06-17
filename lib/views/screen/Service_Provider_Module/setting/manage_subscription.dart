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
import 'package:appointment_booking/views/screen/Service_Provider_Module/setting/widgets/setting_widgets.dart';

class ManageSubscriptionScreen extends StatefulWidget {
  const ManageSubscriptionScreen({super.key});

  @override
  State<ManageSubscriptionScreen> createState() => _ManageSubscriptionScreenState();
}

class _ManageSubscriptionScreenState extends State<ManageSubscriptionScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // In-memory subscription data (Screenshot 2)
  final List<Map<String, String>> subscriptions = [
    {"id": "10", "package": "Standard", "start": "22-May-2026", "end": "22-Jun-2026", "active": "yes"},
    {"id": "9", "package": "Standard", "start": "14-Apr-2026", "end": "14-May-2026", "active": "yes"},
    {"id": "7", "package": "trial", "start": "05-Apr-2026", "end": "12-Apr-2026", "active": "yes"},
    {"id": "8", "package": "Standard", "start": "15-Mar-2026", "end": "14-Apr-2026", "active": "yes"},
  ];

  // In-memory payment records data (Screenshot 5)
  final List<Map<String, String>> payments = [
    {
      "when": "14-Apr-2026 12:07 PM",
      "expected": "10,000.00",
      "actual": "8,500.00",
      "discount": "1,500.00",
      "expected_date": "16-Apr-2026",
      "actual_date": "-",
      "method": "HBL Bank",
      "received_by": "Super Admin",
      "receipt": "View",
      "sub_num": "9"
    },
    {
      "when": "13-Apr-2026 11:11 PM",
      "expected": "45,000.00",
      "actual": "38,250.00",
      "discount": "6,750.00",
      "expected_date": "15-Apr-2026",
      "actual_date": "14-Apr-2026",
      "method": "HBL Bank",
      "received_by": "Super Admin",
      "receipt": "-",
      "sub_num": "8"
    }
  ];

  final List<String> paymentMethods = [
    '- Select Method -',
    'HBL Bank',
    'Bank Transfer',
    'EasyPaisa',
    'JazzCash',
    'Credit Card',
  ];

  final List<String> subNumbers = ['- Select Subscription -', '10', '9', '8', '7'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showAddPaymentDialog() {
    final expectedController = TextEditingController();
    final actualController = TextEditingController();
    final discountController = TextEditingController();
    String selectedMethod = '- Select Method -';
    String selectedSub = '- Select Subscription -';

    Get.dialog(
      StatefulBuilder(
        builder: (context, setDialogState) {
          return SettingsDialogFrame(
            title: "Add payment",
            onClose: () => Get.back(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextWidget(
                  text: "Manually log a new platform payment record for this clinic's subscription.",
                  size: 13,
                  color: kSubText,
                  paddingBottom: 16,
                ),
                CustomTextField(
                  isExpanded: true,
                  labelText: "Expected Amount (PKR)",
                  hintText: "e.g. 10,000.00",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: expectedController,
                  bottom: 16,
                ),
                CustomTextField(
                  isExpanded: true,
                  labelText: "Actual Paid Amount (PKR)",
                  hintText: "e.g. 8,500.00",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: actualController,
                  bottom: 16,
                ),
                CustomTextField(
                  isExpanded: true,
                  labelText: "Discount (PKR)",
                  hintText: "e.g. 1,500.00",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: discountController,
                  bottom: 16,
                ),
                CustomDropDown2(
                  labelText: "Payment Method",
                  hint: "- Select Method -",
                  items: paymentMethods,
                  selectedValue: selectedMethod,
                  onChanged: (val) {
                    setDialogState(() {
                      selectedMethod = val;
                    });
                  },
                  marginBottom: 16,
                ),
                CustomDropDown2(
                  labelText: "Associated Subscription ID",
                  hint: "- Select Subscription -",
                  items: subNumbers,
                  selectedValue: selectedSub,
                  onChanged: (val) {
                    setDialogState(() {
                      selectedSub = val;
                    });
                  },
                  marginBottom: 16,
                ),
                const Gap(10),
                MyButton(
                  buttonText: "Add payment",
                  backgroundColor: kPrimaryColor,
                  fontColor: kWhite,
                  radius: 8,
                  onTap: () {
                    if (expectedController.text.trim().isEmpty || actualController.text.trim().isEmpty) {
                      Get.snackbar(
                        "Validation Error",
                        "Please fill in expected and actual payment amounts.",
                        backgroundColor: Colors.orange,
                        colorText: kWhite,
                        margin: const EdgeInsets.all(16),
                      );
                      return;
                    }
                    if (selectedMethod == '- Select Method -') {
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
                      payments.insert(0, {
                        "when": "Today, ${TimeOfDay.now().format(context)}",
                        "expected": expectedController.text.trim(),
                        "actual": actualController.text.trim(),
                        "discount": discountController.text.isEmpty ? "0.00" : discountController.text.trim(),
                        "expected_date": "Today",
                        "actual_date": "Today",
                        "method": selectedMethod,
                        "received_by": "Super Admin (Logged)",
                        "receipt": "-",
                        "sub_num": selectedSub == '- Select Subscription -' ? "10" : selectedSub,
                      });
                    });

                    Get.back();
                    Get.snackbar(
                      "Payment Logged",
                      "The payment record has been added.",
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kbackground,
      appBar: const CustomAppBarSimpleGreen(title: "Manage Subscription"),
      body: Column(
        children: [
          // Custom tab bar styling
          Container(
            margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            decoration: BoxDecoration(
              color: kWhite,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: kBorderColor.withOpacity(0.5)),
            ),
            child: TabBar(
              controller: _tabController,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                color: kPrimaryColor,
                borderRadius: BorderRadius.circular(8),
              ),
              labelColor: kWhite,
              unselectedLabelColor: kBlack,
              labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              tabs: const [
                Tab(text: "Subscription Plan"),
                Tab(text: "Payment Logs"),
              ],
            ),
          ),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // ───── TAB 1: SUBSCRIPTION PLAN ─────
                SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SettingsSectionHeader(
                        title: "Subscription",
                        subtitle: "View-only list of your subscription periods. Changes are made by your platform administrator.",
                      ),
                      const SettingsInfoBanner(
                        text: "Active: Standard plan until 22-Jun-2026 (started 22-May-2026).",
                      ),
                      const Gap(10),
                      TextWidget(
                        text: "Subscription records",
                        size: 15,
                        weight: FontWeight.w700,
                        color: kBlack,
                        paddingBottom: 12,
                      ),
                      CustomTable(
                        headers: const ["ID", "Package", "Start", "End", "Active"],
                        columnWidths: const [50.0, 90.0, 100.0, 100.0, 60.0],
                        rows: subscriptions.map((sub) {
                          return [
                            TextWidget(text: sub['id'] ?? '', size: 12, color: kBlack, weight: FontWeight.w500),
                            TextWidget(text: sub['package'] ?? '', size: 12, color: kBlack, weight: FontWeight.w600),
                            TextWidget(text: sub['start'] ?? '', size: 12, color: kSubText),
                            TextWidget(text: sub['end'] ?? '', size: 12, color: kSubText),
                            TextWidget(
                              text: sub['active'] ?? '',
                              size: 12,
                              color: sub['active'] == 'yes' ? kSecondaryGreenColor : kSubText,
                              weight: FontWeight.w700,
                            ),
                          ];
                        }).toList(),
                      ),
                    ],
                  ),
                ),

                // ───── TAB 2: PAYMENT HISTORY ─────
                SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                                    text: "Payments",
                                    size: 15,
                                    weight: FontWeight.w700,
                                    color: kBlack,
                                  ),
                                  const Gap(2),
                                  TextWidget(
                                    text: "View-only payment records for Naveed Skin Care.",
                                    size: 11,
                                    color: kSubText,
                                  ),
                                ],
                              ),
                            ),
                            Bounce(
                              onTap: _showAddPaymentDialog,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: kPrimaryColor,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(Icons.payment, color: kWhite, size: 14),
                                    Gap(4),
                                    TextWidget(
                                      text: "Add Payment",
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
                      const Gap(10),
                      TextWidget(
                        text: "Payment records",
                        size: 15,
                        weight: FontWeight.w700,
                        color: kBlack,
                        paddingBottom: 12,
                      ),
                      CustomTable(
                        headers: const [
                          "When",
                          "Expected",
                          "Actual",
                          "Discount",
                          "Expected Date",
                          "Actual Date",
                          "Method",
                          "Received By",
                          "Receipt",
                          "Sub #"
                        ],
                        columnWidths: const [
                          150.0,
                          80.0,
                          80.0,
                          80.0,
                          100.0,
                          100.0,
                          90.0,
                          100.0,
                          60.0,
                          60.0
                        ],
                        rows: payments.map((pay) {
                          return [
                            TextWidget(text: pay['when'] ?? '', size: 11, color: kBlack, weight: FontWeight.w500),
                            TextWidget(text: pay['expected'] ?? '', size: 11, color: kBlack),
                            TextWidget(text: pay['actual'] ?? '', size: 11, color: kBlack, weight: FontWeight.w600),
                            TextWidget(text: pay['discount'] ?? '', size: 11, color: kSubText),
                            TextWidget(text: pay['expected_date'] ?? '', size: 11, color: kSubText),
                            TextWidget(text: pay['actual_date'] ?? '', size: 11, color: kSubText),
                            TextWidget(text: pay['method'] ?? '', size: 11, color: kBlack, weight: FontWeight.w600),
                            TextWidget(text: pay['received_by'] ?? '', size: 11, color: kSubText),
                            TextWidget(
                              text: pay['receipt'] ?? '',
                              size: 11,
                              color: pay['receipt'] == 'View' ? kPrimaryColor : kSubText,
                              weight: pay['receipt'] == 'View' ? FontWeight.w700 : FontWeight.w400,
                            ),
                            TextWidget(text: pay['sub_num'] ?? '', size: 11, color: kBlack, weight: FontWeight.w500),
                          ];
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
