import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class EventDetailScreen extends StatelessWidget {
  final Map<String, dynamic> event;

  const EventDetailScreen({super.key, required this.event});

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case "today":
        return Colors.amber;
      case "upcoming":
        return Colors.blue;
      case "missed":
        return Colors.red;
      case "completed":
        return Colors.green;
      default:
        return kPrimaryColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = event["status"];
    final bookingStatus = event["bookingStatus"];
    final statusColor = _statusColor(status);

    final bool isMissed = status == "missed";
    final bool isToday = status == "today";

 
    return Scaffold(
      backgroundColor: kbackground,

      appBar: AppBar(title: const Text("Event Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _section("Booking Summary", [
              _row("Doctor", event["doctorName"]),
              _row("Clinic", event["clinicName"]),
              _row("Clinic Address", event["clinicAddress"] ?? "--"),
              _row("Rating", "${event["rating"]} ⭐"),
              _row("Contact", event["clinicContact"] ?? "--"),
              _row("Time", event["slotTime"]),
              _row("Status", _chip(status, statusColor)),
              _row("Duration", "90 minutes"),
            ]),

            _section("Slot Info", [
              _row("Time", event["slotTime"]),
              _row("Date", event["date"]),
              _row("Day", event["day"] ?? "N/A"),
            ]),

            _section("Clinic Summary", [
              _row("Clinic Hours", event["clinicHours"] ?? "N/A"),
              _row("Services Offered", event["servicesOffered"] ?? "N/A"),
            ]),

            _section("Doctor Notes", [
              _row("Notes", event["doctorSummary"] ?? "N/A"),
              _row("Reports to Bring", event["reportsToBring"] ?? "N/A"),
              _row(
                "Previous Reports to Bring",
                event["previousReportsToBring"] ?? "N/A",
              ),
            ]),

            _section("Payment Details", [
              _row("Fee To Pay", isToday ? "${event["feeToPay"]} PKR" : "N/A"),
              _row("Fee Paid", "${event["feePaid"]} PKR"),
              _row("Payment Method", event["paymentMethod"] ?? "N/A"),
              _row("Transaction ID", event["transactionId"] ?? "N/A"),
            ]),

            _section("Status", [
              _row("Appointment Status", status.toUpperCase()),
              _row("Booking Status", bookingStatus.toUpperCase()),
            ]),

            const Gap(20),

            if (isMissed)
              MyButton(
                buttonText: "Reschedule",
                backgroundColor: Colors.red,
                onTap: () {
                  // Handle reschedule logic
                },
              ),
            const Gap(20),
          ],
        ),
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
    return Container(
      width: double.infinity, // Ensure full width
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget(text: title, size: 14, weight: FontWeight.w600),
          const Gap(8),
          ...children,
        ],
      ),
    );
  }

  Widget _row(String title, dynamic value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextWidget(text: title, size: 12, color: kBlacklightColor),
          value is String
              ? TextWidget(text: value, size: 12, weight: FontWeight.w600)
              : value, // Check if value is String
        ],
      ),
    );
  }

  Widget _text(String value) {
    return TextWidget(text: value, size: 12, color: kBlacklightColor);
  }

  Widget _chip(String status, Color color) {
    return Container(
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: TextWidget(text: status.toUpperCase(), size: 12, color: color),
    );
  }
}
