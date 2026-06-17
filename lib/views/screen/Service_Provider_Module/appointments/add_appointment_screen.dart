// lib/views/screen/Service_Provider_Module/appointments/add_appointment_screen.dart

import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/models/patient_appointment.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/appointments/appointment_widgets.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_dropdown.dart';
import 'package:appointment_booking/views/widgets/custom_textfield.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddAppointmentScreen extends StatefulWidget {
  /// Called when user taps "Create appointment" — passes the new item back
  final void Function(PatientAppointment newItem) onAppointmentCreated;

  const AddAppointmentScreen({super.key, required this.onAppointmentCreated});

  @override
  State<AddAppointmentScreen> createState() => _AddAppointmentScreenState();
}

class _AddAppointmentScreenState extends State<AddAppointmentScreen> {
  // ── When & Where ─────────────────────────────────────────────────────────
  DateTime _selectedDate = DateTime.now();
  String _location = "My Home";
  TimeOfDay _startTime = TimeOfDay.now();
  late TimeOfDay _endTime;

  // ── Patient Details ───────────────────────────────────────────────────────
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _reasonCtrl = TextEditingController();

  final List<String> _locationOptions = [
    "My Home",
    "PAF Hospital",
    "Online",
    "Other",
  ];

  @override
  void initState() {
    super.initState();
    // Default end time = start + 5 min
    final now = DateTime.now();
    _endTime = TimeOfDay.fromDateTime(now.add(const Duration(minutes: 5)));
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _reasonCtrl.dispose();
    super.dispose();
  }

  // ── Helpers ───────────────────────────────────────────────────────────────
  String _formatDate(DateTime d) => DateFormat('dd/MM/yyyy').format(d);

  String _formatTime(TimeOfDay t) {
    final h = t.hour.toString().padLeft(2, '0');
    final m = t.minute.toString().padLeft(2, '0');
    return "$h:$m";
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) => Theme(
        data: Theme.of(
          context,
        ).copyWith(colorScheme: ColorScheme.light(primary: kPrimaryColor)),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _pickTime({required bool isStart}) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: isStart ? _startTime : _endTime,
      builder: (context, child) => Theme(
        data: Theme.of(
          context,
        ).copyWith(colorScheme: ColorScheme.light(primary: kPrimaryColor)),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startTime = picked;
          // Auto-advance end time by 5 min
          final base = DateTime(2000, 1, 1, picked.hour, picked.minute);
          final advanced = base.add(const Duration(minutes: 5));
          _endTime = TimeOfDay.fromDateTime(advanced);
        } else {
          _endTime = picked;
        }
      });
    }
  }

  void _submit() {
    final name = _nameCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();

    if (name.isEmpty || phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Full name and phone are required"),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      return;
    }

    final newItem = PatientAppointment(
      patientName: name,
      contact: phone,
      clinicLocation: _location,
      time: "${_formatTime(_startTime)} - ${_formatTime(_endTime)}",
      note: _reasonCtrl.text.trim().isEmpty
          ? "No reason given"
          : _reasonCtrl.text.trim(),
      status: "Today", // new appointments land in "Today" tab
      bill: "Unpaid",
    );

    widget.onAppointmentCreated(newItem);
    Get.back();
  }

  // ── Build ─────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      backgroundColor: kbackground,

      body: AnimatedListView(
        padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Bounce(
                    onTap: () {
                      Get.back();
                    },
                    child: SizedBox(
                      child: CommonImageView(
                        imagePath: Assets.imagesBackArrowAppbar,
                        height: 30,
                      ),
                    ),
                  ),
                  TextWidget(
                    text: "Add new appointment",
                    size: 20,
                    weight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                  SizedBox(width: 20),
                ],
              ),
              const Gap(20),

              // ── Subtitle ────────────────────────────────────────────────
              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                  children: const [
                    TextSpan(
                      text:
                          "Create a booking for a patient. Times default to now through 5 minutes later. The appointment stays ",
                    ),
                    TextSpan(
                      text: "pending",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                    TextSpan(
                      text:
                          " until you accept it. Availability is checked for the selected location.",
                    ),
                  ],
                ),
              ),

              const Gap(20),

              // ── WHEN & WHERE card ────────────────────────────────────────
              SectionCard(
                title: "WHEN & WHERE",
                child: Column(
                  children: [
                    // Row 1: Date | Location
                    Row(
                      children: [
                        // Date — tappable field
                        Expanded(
                          child: _LabeledField(
                            label: "Date",
                            child: GestureDetector(
                              onTap: _pickDate,
                              child: Container(
                                height: 48,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: kWhite,
                                  border: Border.all(color: kPrimaryColor),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  _formatDate(_selectedDate),
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: kPrimaryColor,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const Gap(12),

                        // Location dropdown
                        Expanded(
                          child: _LabeledField(
                            label: "Location",
                            child: CustomDropDown2(
                              hint: "Location",
                              items: _locationOptions,
                              selectedValue: _location,
                              marginBottom: 0,
                              onChanged: (v) =>
                                  setState(() => _location = v.toString()),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const Gap(14),

                    // Row 2: Start time | End time
                    Row(
                      children: [
                        Expanded(
                          child: _LabeledField(
                            label: "Start time",
                            child: GestureDetector(
                              onTap: () => _pickTime(isStart: true),
                              child: _TimeBox(label: _formatTime(_startTime)),
                            ),
                          ),
                        ),
                        const Gap(12),
                        Expanded(
                          child: _LabeledField(
                            label: "End time",
                            child: GestureDetector(
                              onTap: () => _pickTime(isStart: false),
                              child: _TimeBox(label: _formatTime(_endTime)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const Gap(16),

              // ── PATIENT DETAILS card ─────────────────────────────────────
              SectionCard(
                title: "PATIENT DETAILS",
                child: Column(
                  children: [
                    CustomTextField(
                      controller: _nameCtrl,
                      labelText: "Full name",
                      hintText: "Patient name",
                      haveLebelText: true,
                      lableColor: Colors.black87,
                      txtColor: Colors.black87,
                      isExpanded: true,
                      height: 48,
                      radius: 8,
                      outlineBorderColor: kBorderColor,
                      focusedBorderColor: kPrimaryColor,
                      bottom: 0,
                    ),
                    const Gap(20),
                    CustomTextField(
                      controller: _emailCtrl,
                      labelText: "Email",
                      hintText: "patient@example.com",
                      haveLebelText: true,
                      lableColor: Colors.black87,
                      txtColor: Colors.black87,
                      isExpanded: true,
                      height: 48,
                      radius: 8,
                      outlineBorderColor: kBorderColor,
                      focusedBorderColor: kPrimaryColor,
                      bottom: 0,
                    ),
                    const Gap(20),
                    CustomTextField(
                      controller: _phoneCtrl,
                      labelText: "Phone",
                      hintText: "03XXXXXXXXX",
                      haveLebelText: true,
                      lableColor: Colors.black87,
                      txtColor: Colors.black87,
                      isExpanded: true,
                      height: 48,
                      radius: 8,
                      outlineBorderColor: kBorderColor,
                      focusedBorderColor: kPrimaryColor,
                      bottom: 0,
                    ),

                    const Gap(20),

                    // Reason — multiline
                    MultilineInputField(
                      controller: _reasonCtrl,
                      label: "Reason for visit (optional)",
                      hint: "Brief note about the visit",
                      minLines: 3,
                    ),
                  ],
                ),
              ),

              const Gap(28),

              // ── Create appointment button ────────────────────────────────
              MyButton(
                buttonText: "Create appointment",
                hasgrad: true,
                onTap: _submit,
              ),

              const Gap(16),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _LabeledField — label text above any arbitrary child widget
// ─────────────────────────────────────────────────────────────────────────────
class _LabeledField extends StatelessWidget {
  final String label;
  final Widget child;

  const _LabeledField({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const Gap(7),
        child,
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _TimeBox — tappable read-only time display box
// ─────────────────────────────────────────────────────────────────────────────
class _TimeBox extends StatelessWidget {
  final String label;
  const _TimeBox({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: kWhite,
        border: Border.all(color: kBorderColor),
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.centerLeft,
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
      ),
    );
  }
}
