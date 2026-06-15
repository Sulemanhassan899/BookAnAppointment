import 'package:flutter/material.dart';

class NeonCard extends StatelessWidget {
  final Widget child;
  final double intensity;
  final double glowSpread;
  final bool shouldGlow;

  const NeonCard({
    super.key,
    required this.child,
    required this.intensity,
    required this.glowSpread,
    this.shouldGlow = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow:
            shouldGlow
                ? [
                  BoxShadow(
                    color: Color(0xFFBA2387).withOpacity(0.7),
                    blurRadius: glowSpread * 20,
                    spreadRadius: glowSpread * 0.2,
                  ),
                ]
                : null,
      ),
      child: child,
    );
  }
}
