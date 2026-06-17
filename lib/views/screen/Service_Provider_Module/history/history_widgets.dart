import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/models/patient_history_model.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

/// ─────────────────────────────────────────────
/// CARD WRAPPER (same UI, better depth)
/// ─────────────────────────────────────────────
class _CardShell extends StatelessWidget {
  final Widget child;
  const _CardShell({required this.child});

  @override
  Widget build(BuildContext context) {
    return Bounce(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: kWhite,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: kBorderColor.withOpacity(0.35)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}

/// ─────────────────────────────────────────────
/// PROFILE CARD (no layout change)
/// ─────────────────────────────────────────────
class ProfileCard extends StatelessWidget {
  final PatientHistory patient;
  const ProfileCard({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: kPrimaryColor.withOpacity(0.10),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: TextWidget(
              text: patient.name.isNotEmpty ? patient.name[0] : "?",
              size: 26,
              weight: FontWeight.w700,
              color: kPrimaryColor,
            ),
          ),
          const Gap(14),
          Expanded(
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(
                  text: patient.name,
                  size: 16,
                  weight: FontWeight.w700,
                  color: kBlack,
                ),

                _InfoRow(Icons.phone_outlined, patient.phone),

                _InfoRow(Icons.email_outlined, patient.email),

                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: patient.clinicsVisited
                      .map((c) => _Pill(label: c))
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ─────────────────────────────────────────────
/// STATS ROW (same UI, only polish)
/// ─────────────────────────────────────────────
class StatsRow extends StatelessWidget {
  final PatientHistory patient;
  const StatsRow({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatBox(
            icon: Icons.calendar_month_outlined,
            label: "Total Visits",
            value: "${patient.totalVisits}",
            color: kPrimaryColor,
          ),
        ),
        const Gap(10),
        Expanded(
          child: _StatBox(
            icon: Icons.payments_outlined,
            label: "Total Paid",
            value: "Rs ${patient.totalPaid.toStringAsFixed(0)}",
            color: Colors.green,
          ),
        ),
        const Gap(10),
        Expanded(
          child: _StatBox(
            icon: Icons.location_city_outlined,
            label: "Clinics",
            value: "${patient.clinicsVisited.length}",
            color: Colors.blue,
          ),
        ),
      ],
    );
  }
}

/// ─────────────────────────────────────────────
/// VISIT CARD (VISUAL POLISH ONLY)
/// ─────────────────────────────────────────────
class VisitCard extends StatelessWidget {
  final PatientVisit visit;
  final int visitNumber;

  const VisitCard({super.key, required this.visit, required this.visitNumber});

  Color get _statusColor {
    switch (visit.status.toLowerCase()) {
      case "accepted":
        return Colors.green;
      case "pending":
        return Colors.orange;
      case "rejected":
        return Colors.red;
      default:
        return kPrimaryColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _Pill(label: "Visit #$visitNumber"),
              const Gap(8),
              _Pill(label: visit.status, color: _statusColor),
              const Spacer(),
              Text(
                visit.date,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: kBlacklightColor,
                ),
              ),
            ],
          ),

          const Gap(12),
          const Divider(height: 1),
          const Gap(12),

          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              _Detail("Time", visit.time, Icons.access_time_outlined),
              _Detail(
                "Clinic",
                visit.clinicLocation,
                Icons.location_on_outlined,
              ),
              _Detail(
                "Payment",
                visit.paymentReceived == "Yes" ? "Paid" : "Unpaid",
                Icons.payments_outlined,
                color: visit.paymentReceived == "Yes"
                    ? Colors.green
                    : Colors.red,
              ),
            ],
          ),

          const Gap(12),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kbackground,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: kBorderColor.withOpacity(0.25)),
            ),
            child: Column(
              spacing: 10,
              children: [
                _amount("Payable", visit.payable),
                _amount("Discount", -visit.discount),
                const Divider(height: 1, color: kBlack),
                _amount("Net", visit.netPayable, bold: true),
              ],
            ),
          ),

          const Gap(10),

          _Detail(
            "Payment Method",
            visit.paymentMethod,
            Icons.credit_card_outlined,
          ),

          if (visit.note.isNotEmpty) ...[
            const Gap(10),
            Text(
              visit.note,
              style: TextStyle(color: kBlacklightColor, height: 1.4),
            ),
          ],
        ],
      ),
    );
  }
}

/// ─────────────────────────────────────────────
/// SMALL WIDGETS (ONLY POLISH)
/// ─────────────────────────────────────────────

class _Pill extends StatelessWidget {
  final String label;
  final Color? color;

  const _Pill({required this.label, this.color});

  @override
  Widget build(BuildContext context) {
    final c = color ?? kPrimaryColor;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: c.withOpacity(0.10),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: c.withOpacity(0.25)),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: c),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: kBlacklightColor),
        const Gap(6),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13,
              color: kBlack,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatBox({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const Gap(6),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
          const Gap(2),
          Text(
            label,
            style: const TextStyle(fontSize: 10, color: kBlacklightColor),
          ),
        ],
      ),
    );
  }
}

class _Detail extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color? color;

  const _Detail(this.label, this.value, this.icon, {this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color ?? kBlacklightColor),
        const Gap(6),
        Text("$label: $value", style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}

Widget _amount(String label, double value, {bool bold = false}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        label,
        style: TextStyle(fontWeight: bold ? FontWeight.w700 : FontWeight.w400),
      ),
      Text(
        "Rs ${value.toStringAsFixed(0)}",
        style: TextStyle(fontWeight: bold ? FontWeight.w700 : FontWeight.w500),
      ),
    ],
  );
}

/// ─────────────────────────────────────────────
/// BADGE
/// ─────────────────────────────────────────────
class VisitCountBadge extends StatelessWidget {
  final int count;
  const VisitCountBadge({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: kPrimaryColor.withOpacity(0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        "$count",
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: kPrimaryColor,
        ),
      ),
    );
  }
}
