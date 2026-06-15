import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/appointment_slot.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// ── Mock database keyed by "yyyy-MM-dd" ──────────────────────────────────

Map<String, List<AppointmentSlot>> _buildSlotDatabase() {
  final now = DateTime.now();
  String key(DateTime d) => DateFormat('yyyy-MM-dd').format(d);

  return {
    key(now): const [
      AppointmentSlot(time: "09:00", location: "PAF Hospital"),
      AppointmentSlot(time: "09:30", location: "PAF Hospital"),
      AppointmentSlot(time: "11:00", location: "PAF Hospital"),
      AppointmentSlot(time: "14:00", location: "City Clinic"),
      AppointmentSlot(time: "15:30", location: "City Clinic"),
    ],
    key(now.add(const Duration(days: 1))): const [
      AppointmentSlot(time: "10:00", location: "Lumina Center"),
      AppointmentSlot(time: "10:30", location: "Lumina Center"),
      AppointmentSlot(time: "11:00", location: "Lumina Center"),
    ],
    key(now.add(const Duration(days: 2))): const [
      AppointmentSlot(time: "09:00", location: "PAF Hospital"),
      AppointmentSlot(time: "09:15", location: "PAF Hospital"),
      AppointmentSlot(time: "10:00", location: "PAF Hospital"),
      AppointmentSlot(time: "18:00", location: "My Home"),
      AppointmentSlot(time: "18:30", location: "My Home"),
      AppointmentSlot(time: "19:00", location: "My Home"),
    ],
    key(now.add(const Duration(days: 3))): const [
      AppointmentSlot(time: "11:00", location: "Lumina Center"),
      AppointmentSlot(time: "11:30", location: "Lumina Center"),
      AppointmentSlot(time: "14:00", location: "Lumina Center"),
    ],
    key(now.add(const Duration(days: 5))): const [
      AppointmentSlot(time: "08:00", location: "PAF Hospital"),
      AppointmentSlot(time: "16:00", location: "My Home"),
      AppointmentSlot(time: "16:30", location: "My Home"),
    ],
  };
}

// ── Main widget ───────────────────────────────────────────────────────────

class AppointmentSlotList extends StatefulWidget {
  final DateTime selectedDate;
  final ValueChanged<AppointmentSlot?> onSlotSelected;

  const AppointmentSlotList({
    super.key,
    required this.selectedDate,
    required this.onSlotSelected,
  });

  @override
  State<AppointmentSlotList> createState() => _AppointmentSlotListState();
}

class _AppointmentSlotListState extends State<AppointmentSlotList> {
  final Map<String, List<AppointmentSlot>> _db = _buildSlotDatabase();
  int? _selectedIndex;

  String _key(DateTime d) => DateFormat('yyyy-MM-dd').format(d);

  List<AppointmentSlot> get _slots =>
      _db[_key(widget.selectedDate)] ?? const [];

  @override
  void didUpdateWidget(AppointmentSlotList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!DateUtils.isSameDay(oldWidget.selectedDate, widget.selectedDate)) {
      setState(() => _selectedIndex = null);
      widget.onSlotSelected(null);
    }
  }

  void _onTap(int index) {
    setState(() {
      if (_selectedIndex == index) {
        _selectedIndex = null;
        widget.onSlotSelected(null);
      } else {
        _selectedIndex = index;
        widget.onSlotSelected(_slots[index]);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_slots.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: TextWidget(
          text: "No slots available for this date",
          size: 14,
          color: kSubText,
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _slots.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2,
      ),
      itemBuilder: (_, index) {
        final slot = _slots[index];
        final isSelected = _selectedIndex == index;

        return Bounce(
          onTap: () => _onTap(index),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected ? kPrimaryColor : kWhite,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: kBorderColor),
            ),
            child: Column(
              spacing: 4,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextWidget(
                  text: slot.time,
                  weight: FontWeight.w600,
                  color: isSelected ? kWhite : kBlack,
                ),
                TextWidget(
                  text: slot.location,
                  size: 12,
                  color: isSelected ? kWhite : kSubText,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class AppointmentSlot {
  final String time;
  final String location;
  final bool isAvailable;

  const AppointmentSlot({
    required this.time,
    required this.location,
    this.isAvailable = true,
  });
}
