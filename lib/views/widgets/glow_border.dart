import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:appointment_booking/constants/all_colors.dart';

class NeonCard extends StatefulWidget {
  final Widget child;
  final double intensity;
  final double glowSpread;
  final double borderRadius;

  const NeonCard({
    super.key,
    required this.child,
    this.intensity = 0.3,
    this.glowSpread = 5.0,
    this.borderRadius = 16.0,
  });

  @override
  _NeonCardState createState() => _NeonCardState();
}

class _NeonCardState extends State<NeonCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: GlowRectanglePainter(
            progress: _controller.value,
            intensity: widget.intensity,
            glowSpread: widget.glowSpread,
            borderRadius: widget.borderRadius,
          ),
          child: widget.child,
        );
      },
    );
  }
}

class GlowRectanglePainter extends CustomPainter {
  final double progress;
  final double intensity;
  final double glowSpread;
  final double borderRadius;

  GlowRectanglePainter({
    required this.progress,
    required this.intensity,
    required this.glowSpread,
    required this.borderRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));

    final gradient = ui.Gradient.radial(
      Offset(size.width / 2, size.height / 2),
      size.width * glowSpread,
      [kWhite.withOpacity(0.1), kWhite.withOpacity(0.1), kPrimaryColor],
      [0.1, 0.45, 1.0],
    );

    final backgroundPaint = Paint()
      ..shader = gradient
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 20);

    canvas.drawRRect(rrect.inflate(10), backgroundPaint);

    final fillPaint = Paint()..color = kTransperentColor;
    canvas.drawRRect(rrect, fillPaint);

    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..shader = ui.Gradient.linear(
        Offset(0, 0),
        Offset(size.width, size.height),
        [kPurple, kbackgroundBlue2Container],
      );

    canvas.drawRRect(rrect, borderPaint);
  }

  @override
  bool shouldRepaint(GlowRectanglePainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.intensity != intensity ||
        oldDelegate.glowSpread != glowSpread ||
        oldDelegate.borderRadius != borderRadius;
  }
}
