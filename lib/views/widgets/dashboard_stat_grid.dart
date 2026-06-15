import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';

// ─────────────────────────────────────────────
// GENERIC MODEL
// ─────────────────────────────────────────────
class OverviewCardModel {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final double? amount;
  final int? count;
  final String? currencySymbol;
  final String? dateRange;

  const OverviewCardModel({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    this.amount,
    this.count,
    this.currencySymbol,
    this.dateRange,
  });
}

// ─────────────────────────────────────────────
// MAIN UNIFIED GRID (2x2 Layout)
// ─────────────────────────────────────────────
class UnifiedOverviewGrid extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData headerIcon;
  final Color headerColor;
  final List<OverviewCardModel> items;

  const UnifiedOverviewGrid({
    super.key,
    required this.title,
    required this.subtitle,
    required this.headerIcon,
    required this.headerColor,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _UnifiedHeader(
          icon: headerIcon,
          color: headerColor,
          title: title,
          subtitle: subtitle,
        ),
        // Gap removed as requested
        GridView.builder(
          shrinkWrap: true,
          padding: const EdgeInsets.only(top: 10),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 columns
            crossAxisSpacing: 16,
            mainAxisSpacing: 24,
            childAspectRatio: 1.6,
          ),
          itemBuilder: (_, i) => _UnifiedCard(model: items[i]),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// UNIFIED CARD
// ─────────────────────────────────────────────
class _UnifiedCard extends StatelessWidget {
  final OverviewCardModel model;

  const _UnifiedCard({required this.model});

  @override
  Widget build(BuildContext context) {
    final isAmount = model.amount != null;

    return Bounce(
      child: Container(
        decoration: BoxDecoration(
          color: kWhite,
          boxShadow: [
            BoxShadow(
              color: kBlack.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 12,
              decoration: BoxDecoration(
                color: model.color,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextWidget(
                      text: model.title.toUpperCase(),
                      size: 12,
                      weight: FontWeight.bold,
                    ),

                    const SizedBox(height: 4),

                    TextWidget(
                      text: isAmount
                          ? '${model.currencySymbol ?? ''}${model.amount!.toStringAsFixed(2)}'
                          : '${model.count ?? 0}',
                      size: 20,
                      weight: FontWeight.bold,
                    ),
                    const SizedBox(height: 4),
                    TextWidget(
                      text: model.subtitle.toUpperCase(),
                      size: 12,
                      color: kBlack,
                      weight: FontWeight.w400,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// HEADER
// ─────────────────────────────────────────────
class _UnifiedHeader extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  const _UnifiedHeader({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 12,
      ), // Applied bottom padding here instead of gap
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 8),
          TextWidget(text: title, weight: FontWeight.w600, size: 16),
        ],
      ),
    );
  }
}
