import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/models/patient_appointment.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:flutter/services.dart';

class AppointmentCard extends StatelessWidget {
  final PatientAppointment item;
  final Color statusColor;
  final VoidCallback? onHistory;

  const AppointmentCard({
    super.key,
    required this.item,
    required this.statusColor,
    this.onHistory,
  });

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () {},
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: kWhite,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: kBorderColor.withOpacity(0.4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: TextWidget(
                    text: item.patientName,
                    size: 15,
                    weight: FontWeight.w700,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: TextWidget(
                    text: item.status,
                    size: 12,
                    color: statusColor,
                    weight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            _row("Name", item.patientName),
            const SizedBox(height: 6),
            _row("Time", item.time),
            const SizedBox(height: 6),
            _row("Clinic", item.clinicLocation),
            const SizedBox(height: 6),
            _row("Contact", item.contact),
            const SizedBox(height: 6),
            _row("Note", item.note),

            const SizedBox(height: 12),

            // BOTTOM ROW
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      item.bill.toLowerCase() == "paid"
                          ? Icons.check_circle
                          : Icons.pending,
                      size: 18,
                      color: item.bill.toLowerCase() == "paid"
                          ? Colors.green
                          : Colors.orange,
                    ),
                    const SizedBox(width: 6),
                    TextWidget(
                      text: item.bill,
                      size: 12,
                      weight: FontWeight.w600,
                      color: item.bill.toLowerCase() == "paid"
                          ? Colors.green
                          : Colors.orange,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(
          text: "$label:",
          size: 14,
          color: kBlack,
          weight: FontWeight.w600,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextWidget(
            text: value,
            size: 14,
            color: kBlacklightColor,
            weight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
