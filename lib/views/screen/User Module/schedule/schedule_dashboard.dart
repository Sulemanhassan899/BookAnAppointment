import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/constants/app_sizes.dart';
import 'package:appointment_booking/views/screen/User%20Module/schedule/request_sent.dart';
import 'package:appointment_booking/views/widgets/appointment_slot.dart';
import 'package:appointment_booking/views/widgets/category_section.dart';
import 'package:appointment_booking/views/widgets/place_card.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_appbar.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:appointment_booking/views/widgets/weekly_calender.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ScheduleDashboardScreen extends StatefulWidget {
  const ScheduleDashboardScreen({super.key});

  @override
  State<ScheduleDashboardScreen> createState() =>
      _ScheduleDashboardScreenState();
}

class _ScheduleDashboardScreenState extends State<ScheduleDashboardScreen> {
  // ── State ──────────────────────────────────────────────────────────────
  DateTime _selectedDate = DateTime.now(); // drives slot list
  AppointmentSlot? _selectedSlot; // drives book button

  // ── Callbacks ──────────────────────────────────────────────────────────

  void _onDateSelected(DateTime date) {
    setState(() {
      _selectedDate = date;
      _selectedSlot = null; // clear old slot when date changes
    });
  }

  void _onSlotSelected(AppointmentSlot? slot) {
    setState(() => _selectedSlot = slot);
  }

  void _onBookTapped() {
    if (_selectedSlot == null) return;

    // Prepare data map
    final Map<String, dynamic> appointmentData = {
      "doctorName":
          "Dr. James Wilson", // Replace with dynamic data if available
      "specialty": "Senior Cardiologist",
      "date":
          "${_selectedDate.day} ${_selectedDate.month}, ${_selectedDate.year}",
      "time": _selectedSlot!.time,
    };

    Get.to(() => RequestSentScreen(appointmentData: appointmentData));
  }

  @override
  Widget build(BuildContext context) {
    final bool canBook = _selectedSlot != null;

 
    return Scaffold(
      backgroundColor: kbackground,

      body: AnimatedListView(
        padding: const EdgeInsets.all(10),
        children: [
          // ── App bar ──────────────────────────────────────────────────
          CustomAppBar(
            showWelcomeText: true,
            showUserName: true,
            welcomeText: "Welcome Back!",
            userName: "User Dashboard",
            showNotificationButton: true,
          ),
          const Gap(20),

          // ── Categories ───────────────────────────────────────────────
          CategoriesSection(onCategoryChanged: (category) {}),
          const Gap(20),

          // ── Place card ───────────────────────────────────────────────
          const PlaceCard(),
          const Gap(20),

          // ── Weekly Calender───────────────────────────────────────────────
          WeeklyCalendar(
            selectedDate: _selectedDate,
            onDateSelected: _onDateSelected, // ← was empty () {}  FIXED
          ),
          const Gap(20),

          // ── Section heading ──────────────────────────────────────────
          Row(
            children: [
              TextWidget(
                text: "Available Slots",
                size: 18,
                weight: FontWeight.w600,
                color: kBlack,
              ),
              if (_selectedSlot != null) ...[
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: kPrimaryColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: TextWidget(
                    text: "${_selectedSlot!.time} · ${_selectedSlot!.location}",
                    size: 12,
                    color: kPrimaryColor,
                    weight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
          const Gap(12),

          AppointmentSlotList(
            key: ValueKey(_selectedDate.toIso8601String()),
            selectedDate: _selectedDate,
            onSlotSelected: _onSlotSelected,
          ),
          const Gap(30),

          // ── Book button ──────────────────────────────────────────────
          AnimatedOpacity(
            opacity: canBook ? 1.0 : 0.45,
            duration: const Duration(milliseconds: 250),
            child: MyButton(
              backgroundColor: canBook ? kPrimaryColor : kGreyColor150,
              fontColor: kWhite,
              radius: 8,
              onTap: () {
                _onBookTapped();
              },
              buttonText: canBook
                  ? 'Book Appointment'
                  : 'Select a Slot to Book',
            ),
          ),
          const Gap(20),
        ],
      ),
    );
  }
}
