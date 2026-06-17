// lib/views/screen/Service_Provider_Module/appointments/appointment_detail_screen.dart

import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/appointments/appointment_widgets.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_dropdown.dart';
import 'package:appointment_booking/views/widgets/custom_textfield.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/models/patient_appointment.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:get/get.dart';

class AppointmentDetailScreen extends StatefulWidget {
  final PatientAppointment item;

  const AppointmentDetailScreen({super.key, required this.item});

  @override
  State<AppointmentDetailScreen> createState() =>
      _AppointmentDetailScreenState();
}

class _AppointmentDetailScreenState extends State<AppointmentDetailScreen> {
  // ── Dropdowns ─────────────────────────────────────────────────────────────
  String _status = "Pending";
  String _patientVisited = "No";
  String _paymentReceived = "No";
  String _paymentMethod = "Cash"; // default to Cash so bank field is empty

  // ── Controllers ───────────────────────────────────────────────────────────
  late final TextEditingController _payableCtrl;
  late final TextEditingController _discountCtrl;
  late final TextEditingController _netPayableCtrl;
  late final TextEditingController _bankDetailsCtrl;

  // ── Options ───────────────────────────────────────────────────────────────
  final List<String> _statusOptions = ["Accepted", "Pending", "Rejected"];
  final List<String> _visitedOptions = ["Yes", "No"];
  final List<String> _paymentReceivedOptions = ["Yes", "No"];

  // Each entry: { label shown in dropdown, detail shown in bank field }
  final List<Map<String, String>> _paymentMethodOptions = [
    {
      "label": "Cash",
      "detail": "Payment collected in cash — no bank transfer needed.",
    },
    {
      "label": "HBL Bank",
      "detail": "Account: PK08HABB0001557000426803\nBank: Habib Bank Limited (HBL)\nTitle: Clinic Account",
    },
    {
      "label": "JazzCash",
      "detail": "JazzCash Account: 0300-0000000\nTitle: Clinic Name",
    },
    {
      "label": "EasyPaisa",
      "detail": "EasyPaisa Account: 0311-0000000\nTitle: Clinic Name",
    },
    {
      "label": "Bank Transfer",
      "detail": "IBAN: PK00XXXX0000000000000000\nBank: —\nTitle: —",
    },
  ];

  // ── Derived: detail text for the selected payment method ─────────────────
  String get _bankDetail {
    return _paymentMethodOptions
        .firstWhere(
          (m) => m["label"] == _paymentMethod,
          orElse: () => {"detail": ""},
        )["detail"]!;
  }

  // ── Dropdown label list (for CustomDropDown2) ─────────────────────────────
  List<String> get _paymentLabels =>
      _paymentMethodOptions.map((m) => m["label"]!).toList();

  @override
  void initState() {
    super.initState();
    _payableCtrl  = TextEditingController(text: "0.00");
    _discountCtrl = TextEditingController(text: "0.00");
    _netPayableCtrl = TextEditingController(text: "0.00");
    _bankDetailsCtrl = TextEditingController(text: _bankDetail);

    _payableCtrl.addListener(_recalculate);
    _discountCtrl.addListener(_recalculate);
  }

  void _recalculate() {
    final payable  = double.tryParse(_payableCtrl.text)  ?? 0;
    final discount = double.tryParse(_discountCtrl.text) ?? 0;
    _netPayableCtrl.text = (payable - discount).toStringAsFixed(2);
  }

  /// Called every time the payment method dropdown changes.
  void _onPaymentMethodChanged(dynamic value) {
    setState(() {
      _paymentMethod = value.toString();
      // Always sync the bank details field to the selected method's detail
      _bankDetailsCtrl.text = _bankDetail;
    });
  }

  @override
  void dispose() {
    _payableCtrl.dispose();
    _discountCtrl.dispose();
    _netPayableCtrl.dispose();
    _bankDetailsCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      backgroundColor: kbackground,

      body: AnimatedListView(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(20),

              // ── Top bar ─────────────────────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Bounce(
                    onTap: () => Get.back(),
                    child: CommonImageView(
                      imagePath: Assets.imagesBackArrowAppbar,
                      height: 30,
                    ),
                  ),
                  TextWidget(
                    text: "Appointment details",
                    size: 18,
                    weight: FontWeight.w700,
                    color: kBlack,
                  ),
                  const SizedBox(width: 40),
                ],
              ),

              const Gap(20),

              // ── Summary card ─────────────────────────────────────────────
              SummaryCard(
                patientName: widget.item.patientName,
                contact:     widget.item.contact,
                date: DateTime.now().toIso8601String().substring(0, 10),
                time:        widget.item.time,
                note:        widget.item.note,
              ),

              const Gap(20),

              // ── UPDATE APPOINTMENT header ────────────────────────────────
              TextWidget(
                text: "UPDATE APPOINTMENT",
                size: 14,
                weight: FontWeight.w700,
                color: kBlacklightColor,
                paddingBottom: 12,
              ),

              // ── Status + Patient visited ─────────────────────────────────
              Row(
                children: [
                  Expanded(
                    child: CustomDropDown2(
                      hint: "Status",
                      labelText: "Status",
                      items: _statusOptions,
                      selectedValue: _status,
                      marginBottom: 14,
                      onChanged: (v) => setState(() => _status = v.toString()),
                    ),
                  ),
                  const Gap(12),
                  Expanded(
                    child: CustomDropDown2(
                      hint: "Patient visited",
                      labelText: "Patient visited",
                      items: _visitedOptions,
                      selectedValue: _patientVisited,
                      marginBottom: 14,
                      onChanged: (v) =>
                          setState(() => _patientVisited = v.toString()),
                    ),
                  ),
                ],
              ),

              // ── Payment received label + dropdown ────────────────────────
              TextWidget(
                text: "Payment Received",
                size: 14,
                weight: FontWeight.w700,
                color: kBlacklightColor,
                paddingBottom: 12,
              ),
              CustomDropDown2(
                hint: "Payment received",
                items: _paymentReceivedOptions,
                selectedValue: _paymentReceived,
                marginBottom: 14,
                onChanged: (v) =>
                    setState(() => _paymentReceived = v.toString()),
              ),

              // ── Payment details card ─────────────────────────────────────
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: kWhite,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: kBorderColor.withOpacity(0.5)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      text: "Payment details",
                      size: 15,
                      weight: FontWeight.w700,
                      color: kBlack,
                      paddingBottom: 14,
                    ),

                    // Payable + Discount
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: _payableCtrl,
                            labelText: "Payable",
                            hintText: "0.00",
                            haveLebelText: true,
                            lableColor: kBlack,
                            txtColor: kBlack,
                            isExpanded: true,
                            height: 48,
                            radius: 8,
                            outlineBorderColor: kBorderColor,
                            focusedBorderColor: kPrimaryColor,
                            bottom: 14,
                          ),
                        ),
                        const Gap(12),
                        Expanded(
                          child: CustomTextField(
                            controller: _discountCtrl,
                            labelText: "Discount",
                            hintText: "0.00",
                            haveLebelText: true,
                            lableColor: kBlack,
                            txtColor: kBlack,
                            isExpanded: true,
                            height: 48,
                            radius: 8,
                            outlineBorderColor: kBorderColor,
                            focusedBorderColor: kPrimaryColor,
                            bottom: 14,
                          ),
                        ),
                      ],
                    ),

                    // Net payable + Payment method
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: _netPayableCtrl,
                            labelText: "Net payable",
                            hintText: "0.00",
                            haveLebelText: true,
                            lableColor: kBlack,
                            txtColor: kBlacklightColor,
                            isExpanded: true,
                            height: 48,
                            radius: 8,
                            readOnly: true,
                            backgroundColor: kBorderColor.withOpacity(0.15),
                            outlineBorderColor: kBorderColor,
                            focusedBorderColor: kBorderColor,
                            bottom: 14,
                          ),
                        ),
                        const Gap(12),
                        // ── Payment method dropdown ──────────────────────
                        Expanded(
                          child: CustomDropDown2(
                            hint: "Payment method",
                            labelText: "Payment method",
                            // Pass only the string labels
                            items: _paymentLabels,
                            selectedValue: _paymentMethod,
                            marginBottom: 14,
                            onChanged: _onPaymentMethodChanged,
                          ),
                        ),
                      ],
                    ),

                    // ── Bank details — always shows selected method's info ──
                    BankDetailsField(
                      controller: _bankDetailsCtrl,
                      readOnly: true, // auto-filled, not user-editable
                    ),
                  ],
                ),
              ),

              const Gap(24),

              // ── Save button ──────────────────────────────────────────────
              MyButton(
                buttonText: "Save changes",
                hasgrad: true,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text("Appointment updated"),
                      backgroundColor: kPrimaryColor,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                  Get.back();
                },
              ),

              const Gap(16),
            ],
          ),
        ],
      ),
    );
  }
}