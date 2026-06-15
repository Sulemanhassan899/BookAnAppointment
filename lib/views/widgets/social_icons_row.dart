import 'package:flutter/material.dart';
import 'package:bounce/bounce.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';

class SocialRow extends StatelessWidget {
  final List<SocialItem> items;

  const SocialRow({
    super.key,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: items
          .map(
            (item) => _item(item.image, item.onTap),
          )
          .toList(),
    );
  }

  Widget _item(String img, VoidCallback onTap) {
    return Bounce(
      duration: const Duration(milliseconds: 400),
      onTap: onTap,
      child: CommonImageView(
        imagePath: img,
        height: 40,
      ),
    );
  }
}

class SocialItem {
  final String image;
  final VoidCallback onTap;

  SocialItem({
    required this.image,
    required this.onTap,
  });
}