import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

/// ─────────────────────────────────────────────
/// TYPE SELECTOR
/// ─────────────────────────────────────────────
enum ChartType { bar, pie }

/// ─────────────────────────────────────────────
/// MAIN REUSABLE WIDGET
/// ─────────────────────────────────────────────
class InsightsWidget extends StatelessWidget {
  final ChartType type;

  // ✅ OPTIONAL HEADER PARAMS
  final String? title;
  final String? subtitle;
  final IconData? icon;
  final Color? iconColor;

  const InsightsWidget({
    super.key,
    required this.type,
    this.title,
    this.subtitle,
    this.icon,
    this.iconColor,
  });

  bool get _hasHeader => title != null || subtitle != null || icon != null;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// ✅ HEADER (ONLY IF DATA EXISTS)
        if (_hasHeader)
          _UnifiedHeader(
            title: title,
            subtitle: subtitle,
            icon: icon,
            color: iconColor,
          ),

        Container(
          margin: const EdgeInsets.all(12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade200),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
            ],
          ),
          child: type == ChartType.bar ? _barChart() : _pieChart(),
        ),
      ],
    );
  }

  /// ───────────────────────── BAR CHART
  Widget _barChart() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),

        SizedBox(
          height: 200,
          child: BarChart(
            BarChartData(
              gridData: const FlGridData(show: true, drawVerticalLine: false),
              baselineY: 2,
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: 500,
                    reservedSize: 50,
                  ),
                ),
                rightTitles: const AxisTitles(),
                topTitles: const AxisTitles(),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, _) => const Text("HBL Bank"),
                  ),
                ),
              ),
              barGroups: [_barGroup(0, 2300, const Color(0xFF648DE5))],
            ),
          ),
        ),
      ],
    );
  }

  BarChartGroupData _barGroup(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          width: 40, // ✅ FIXED (was 150 causing overflow)
          color: color,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
        ),
      ],
    );
  }

  /// ───────────────────────── PIE CHART
  Widget _pieChart() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),

        SizedBox(
          height: 200,
          child: PieChart(
            PieChartData(
              centerSpaceRadius: 50,
              sectionsSpace: 0,
              sections: [
                PieChartSectionData(
                  value: 30,
                  color: Colors.orange,
                  radius: 25,
                  title: '',
                ),
                PieChartSectionData(
                  value: 330,
                  color: const Color(0xFF48C78E),
                  radius: 25,
                  title: '',
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),

        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _Legend(text: "Booked", color: Colors.orange),
            SizedBox(width: 24),
            _Legend(text: "Available", color: Color(0xFF48C78E)),
          ],
        ),

        const SizedBox(height: 16),

        const Text(
          "Total: 360 min · Booked: 30 min",
          style: TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}

/// ─────────────────────────────────────────────
/// HEADER (REUSABLE + OPTIONAL SAFE)
/// ─────────────────────────────────────────────
class _UnifiedHeader extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final IconData? icon;
  final Color? color;

  const _UnifiedHeader({this.title, this.subtitle, this.icon, this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Row(
        children: [
          /// ICON (OPTIONAL)
          if (icon != null)
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: (color ?? Colors.blue).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color ?? Colors.blue, size: 20),
            ),

          if (icon != null) const SizedBox(width: 10),

          /// TEXTS
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (title != null)
                Text(
                  title!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              if (subtitle != null)
                Text(
                  subtitle!,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// ─────────────────────────────────────────────
/// LEGEND
/// ─────────────────────────────────────────────
class _Legend extends StatelessWidget {
  final String text;
  final Color color;

  const _Legend({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        const SizedBox(width: 4),
        TextWidget(text: text, size: 12),
      ],
    );
  }
}
