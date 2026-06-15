import 'package:flutter/material.dart';

class DashboardStatModel {
  final String title;
  final String? subtitle;
  final String? trailingText; // e.g. "appointments", "date range"
  final double? amount;
  final int? count;

  final IconData icon;
  final Color color;

  const DashboardStatModel({
    required this.title,
    required this.icon,
    required this.color,
    this.subtitle,
    this.trailingText,
    this.amount,
    this.count,
  });
}
