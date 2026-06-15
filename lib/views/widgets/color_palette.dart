
import 'package:flutter/material.dart';

class ColorPaletteWidget extends StatelessWidget {
  final List<Color> colors;

  const ColorPaletteWidget({
    super.key,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // Top row of colors
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: colors.sublist(0, 8).map((color) {
            return Container(
              margin: const EdgeInsets.all(4),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            );
          }).toList(),
        ),
        // Bottom row of colors
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: colors.sublist(8).map((color) {
            return Container(
              margin: const EdgeInsets.all(4),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
