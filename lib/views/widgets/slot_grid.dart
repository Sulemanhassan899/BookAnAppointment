import 'package:appointment_booking/views/widgets/time_slot.dart';
import 'package:flutter/material.dart';

class SlotsGrid extends StatefulWidget {
  const SlotsGrid({super.key});

  @override
  State<SlotsGrid> createState() => _SlotsGridState();
}

class _SlotsGridState extends State<SlotsGrid> {
  String selectedTime = "10:30 AM";

  final times = [
    "09:00 AM",
    "10:30 AM",
    "11:15 AM",
    "01:45 PM",
    "03:30 PM",
    "04:45 PM",
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: times.length,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 2.5,
      ),
      itemBuilder: (_, i) {
        final time = times[i];

        return Center(
          child: TimeSlotWidget(
            time: time,
            isSelected: selectedTime == time,
            isDisabled: time == "04:45 PM",
            onTap: () {
              setState(() => selectedTime = time);
            },
          ),
        );
      },
    );
  }
}

