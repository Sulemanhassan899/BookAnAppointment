import 'package:flutter/material.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:gap/gap.dart';

class GenderButton extends StatefulWidget {
  final String label;
  final String icon;
  final String gender;
  final String selectedGender;
  final Function(String) onSelected;

  const GenderButton({
    super.key,
    required this.label,
    required this.icon,
    required this.gender,
    required this.selectedGender,
    required this.onSelected,
  });

  @override
  _GenderButtonState createState() => _GenderButtonState();
}

class _GenderButtonState extends State<GenderButton> {
  @override
  Widget build(BuildContext context) {
    bool isSelected = widget.selectedGender == widget.gender;

    return GestureDetector(
      onTap: () {
        widget.onSelected(widget.gender);
      },
      child: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: isSelected ? kPrimaryColor : kGreyContainerColor,
              shape: BoxShape.circle,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CommonImageView(imagePath: widget.icon, height: 35),
                const Gap(10),
                TextWidget(
                  text: widget.label,
                  size: 10,
                  weight: FontWeight.w400,
                ),
              ],
            ),
          ),
          const Gap(10),
        ],
      ),
    );
  }
}
