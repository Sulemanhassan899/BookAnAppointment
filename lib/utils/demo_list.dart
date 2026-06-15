// ─────────────────────────────────────────────
// APPOINTMENT STATS (UI DATA ONLY)
// ─────────────────────────────────────────────
import 'package:appointment_booking/models/status_card_model.dart';
import 'package:flutter/material.dart';

final List<DashboardStatModel> appointmentStats = const [
  DashboardStatModel(
    title: 'Today',
    count: 1,
    subtitle: 'appointments',
    icon: Icons.calendar_today_rounded,
    color: Color(0xFF3B5BDB),
  ),
  DashboardStatModel(
    title: 'This Week',
    count: 1,
    subtitle: 'appointments',
    icon: Icons.calendar_view_week_rounded,
    color: Color(0xFF7950F2),
  ),
  DashboardStatModel(
    title: 'This Month',
    count: 1,
    subtitle: 'appointments',
    icon: Icons.calendar_month_rounded,
    color: Color(0xFF2ECC71),
  ),
  DashboardStatModel(
    title: 'Upcoming/Pending',
    count: 0,
    subtitle: 'need action',
    icon: Icons.hourglass_bottom_rounded,
    color: Color.fromARGB(255, 233, 30, 30),
  ),
];

// ─────────────────────────────────────────────
// COLLECTION STATS
// ─────────────────────────────────────────────
final List<DashboardStatModel> collectionStats = const [
  DashboardStatModel(
    title: "Today",
    amount: 2300.00,
    icon: Icons.wb_sunny_outlined,
    color: Color(0xFF2ECC71),
  ),
  DashboardStatModel(
    title: 'This Week',
    amount: 2300.00,
    icon: Icons.date_range_outlined,
    color: Color(0xFF5B7FDE),
    trailingText: 'Jun 15 – Jun 21, 2026',
  ),
  DashboardStatModel(
    title: 'This Month',
    amount: 2300.00,
    icon: Icons.savings_outlined,
    color: Color(0xFFE91E8C),
  ),
  DashboardStatModel(
    title: "Pending",
    amount: 2300.00,
    icon: Icons.pending,
    color: Color.fromARGB(255, 233, 30, 30),
  ),
];
