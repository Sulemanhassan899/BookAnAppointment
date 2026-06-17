// lib/views/screen/Service_Provider_Module/appointments/appointment_widgets.dart

import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:appointment_booking/constants/all_colors.dart';

// ─────────────────────────────────────────────────────────────────────────────
// LocationFilterDelegate — horizontal scrollable chip row as sliver header
// ─────────────────────────────────────────────────────────────────────────────
class LocationFilterDelegate extends SliverPersistentHeaderDelegate {
  final List<Map<String, String>> locationFilters;
  final String selectedLocation;
  final int Function(String) countForLocation;
  final ValueChanged<String> onLocationSelected;

  const LocationFilterDelegate({
    required this.locationFilters,
    required this.selectedLocation,
    required this.countForLocation,
    required this.onLocationSelected,
  });

  @override
  double get minExtent => 56;
  @override
  double get maxExtent => 56;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: kbackground,
      height: 56,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        itemCount: locationFilters.length,
        itemBuilder: (context, i) {
          final label = locationFilters[i]["label"]!;
          return LocationChip(
            label: label,
            count: countForLocation(label),
            isSelected: selectedLocation == label,
            onTap: () => onLocationSelected(label),
          );
        },
      ),
    );
  }

  @override
  bool shouldRebuild(covariant LocationFilterDelegate old) =>
      old.selectedLocation != selectedLocation ||
      old.locationFilters != locationFilters;
}

// ─────────────────────────────────────────────────────────────────────────────
// LocationChip — animated pill with count badge
// ─────────────────────────────────────────────────────────────────────────────
class LocationChip extends StatelessWidget {
  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  const LocationChip({
    super.key,
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? kPrimaryColor : kBorderColor),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : Colors.black87,
              ),
            ),
            const Gap(8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white.withOpacity(0.25)
                    : kPrimaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "$count",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : kPrimaryColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// TabBarDelegate — pins the tab bar while scrolling
// ─────────────────────────────────────────────────────────────────────────────
class TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  const TabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;
  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: kbackground, child: tabBar);
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate old) => false;
}

// ─────────────────────────────────────────────────────────────────────────────
// SummaryCard — read-only patient info card (used on detail screen)
// ─────────────────────────────────────────────────────────────────────────────
class SummaryCard extends StatelessWidget {
  final String patientName;
  final String contact;
  final String date;
  final String time;
  final String note;

  const SummaryCard({
    super.key,
    required this.patientName,
    required this.contact,
    required this.date,
    required this.time,
    required this.note,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kBorderColor.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "SUMMARY",
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: kBlacklightColor,
            ),
          ),
          const Gap(12),
          Row(
            children: [
              Expanded(
                child: SummaryField(label: "Patient Name", value: patientName),
              ),
              Expanded(
                child: SummaryField(label: "Phone No", value: contact),
              ),
            ],
          ),
          const Gap(12),
          Row(
            children: [
              Expanded(
                child: SummaryField(label: "DATE", value: date),
              ),
              Expanded(
                child: SummaryField(label: "TIME", value: time),
              ),
            ],
          ),
          const Gap(12),
          SummaryField(label: "REASON", value: note),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SummaryField — label + value column used inside SummaryCard
// ─────────────────────────────────────────────────────────────────────────────
class SummaryField extends StatelessWidget {
  final String label;
  final String value;

  const SummaryField({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: kBlacklightColor,
          ),
        ),
        const Gap(3),
        Text(
          value,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// BankDetailsField — multiline read-only field matching app border style
// ─────────────────────────────────────────────────────────────────────────────
class BankDetailsField extends StatelessWidget {
  final TextEditingController controller;
  final bool readOnly;

  const BankDetailsField({
    super.key,
    required this.controller,
    this.readOnly = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Bank details",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        ),
        const Gap(7),
        TextFormField(
          controller: controller,
          minLines: 3,
          maxLines: 5,
          readOnly: readOnly,
          style: const TextStyle(color: Colors.black87, fontSize: 14),
          decoration: InputDecoration(
            filled: true,
            fillColor: kWhite,
            hintText: "Bank details appear here",
            hintStyle: TextStyle(
              color: kBlacklightColor,
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: kBorderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: kBorderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: kPrimaryColor),
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SectionCard — white rounded card with a bold section header + child content
// ─────────────────────────────────────────────────────────────────────────────
class SectionCard extends StatelessWidget {
  final String title;
  final Widget child;

  const SectionCard({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kBorderColor.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
              color: Colors.black87,
            ),
          ),
          const Gap(16),
          child,
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// AddAppointmentFAB — the floating action button on the dashboard
// ─────────────────────────────────────────────────────────────────────────────
class AddAppointmentFAB extends StatelessWidget {
  final VoidCallback onTap;

  const AddAppointmentFAB({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: kPrimaryColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: kPrimaryColor.withOpacity(0.35),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// FormSectionLabel — small grey label above a form group (e.g. "WHEN & WHERE")
// ─────────────────────────────────────────────────────────────────────────────
class FormSectionLabel extends StatelessWidget {
  final String text;
  const FormSectionLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.6,
          color: Colors.black87,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// MultilineInputField — editable multiline text field (for reason/notes)
// ─────────────────────────────────────────────────────────────────────────────
class MultilineInputField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final int minLines;

  const MultilineInputField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    this.minLines = 3,
  });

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
        TextFormField(
          controller: controller,
          minLines: minLines,
          maxLines: minLines + 2,
          style: const TextStyle(color: Colors.black87, fontSize: 14),
          decoration: InputDecoration(
            filled: true,
            fillColor: kWhite,
            hintText: hint,
            hintStyle: TextStyle(
              color: kBlacklightColor,
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: kBorderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: kBorderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: kPrimaryColor),
            ),
          ),
        ),
      ],
    );
  }
}
