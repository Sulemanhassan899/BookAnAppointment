import 'package:flutter/material.dart';

class CollectionCardModel {
  final String title;
  final double amount;
  final String currencySymbol;
  final IconData icon;
  final Color color;
  final String? dateRange; // e.g. "Jun 15 – Jun 21, 2026"

  const CollectionCardModel({
    required this.title,
    required this.amount,
    required this.icon,
    required this.color,
    this.currencySymbol = '',
    this.dateRange,
  });
}