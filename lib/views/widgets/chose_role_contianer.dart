import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/constants/all_colors.dart';

class ChooseRoleContainer extends StatelessWidget {
  final String? title, desc, image;
  final int? durationn;
  final double? imageSize, text2size;
  final bool? hasColor;
  final VoidCallback? ontap;
  const ChooseRoleContainer({
    super.key,
    this.title,
    this.desc,
    this.image,
    this.durationn,
    this.imageSize,
    this.hasColor = false,
    this.text2size,
    this.ontap,
  });
  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () async {
        await Future.delayed(const Duration(microseconds: 1000));
        if (ontap != null) ontap!();
      },
      duration: Duration(milliseconds: 300),
      child: Stack(
        children: [
          Animate(
            effects: [
              MoveEffect(
                begin: Offset(-100, 0),
                duration: Duration(milliseconds: durationn ?? 300),
                delay: Duration(milliseconds: 200),
              ),
            ],
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: hasColor == true
                    ? null
                    : Border.all(
                        color: kPrimaryColor.withOpacity(0.3),
                        width: 2,
                      ),
                color: hasColor == true ? kPrimaryColor : kbackground,
              ),
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (image != null)
                    CommonImageView(imagePath: image, height: 55),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      title ?? "Start as a Rider",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: hasColor == true ? kWhite : kPrimaryColor,
                      ),
                    ),
                  ),
                  Container(
                    width: 36,
                    height: 36,
                    padding: EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                    decoration: BoxDecoration(
                      color: hasColor == true ? kWhite : kPrimaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(
                        Icons.arrow_forward_ios,
                        color: hasColor == true ? kPrimaryColor : kWhite,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ChooseRideContainer extends StatelessWidget {
  final String? title, desc, image;
  final int? durationn;
  final double? imageSize, text2size;
  final bool? hasColor;
  final VoidCallback? ontap;
  const ChooseRideContainer({
    super.key,
    this.title,
    this.desc,
    this.image,
    this.durationn,
    this.imageSize,
    this.hasColor = false,
    this.text2size,
    this.ontap,
  });
  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () async {
        await Future.delayed(const Duration(microseconds: 1000));
        if (ontap != null) ontap!();
      },
      duration: Duration(milliseconds: 300),
      child: Stack(
        children: [
          Animate(
            effects: [
              MoveEffect(
                begin: Offset(-100, 0),
                duration: Duration(milliseconds: durationn ?? 300),
                delay: Duration(milliseconds: 200),
              ),
            ],
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: hasColor == true
                    ? null
                    : Border.all(
                        color: kPrimaryColor.withOpacity(0.3),
                        width: 2,
                      ),
                color: hasColor == true ? kPrimaryColor : kbackground,
              ),
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (image != null)
                    CommonImageView(imagePath: image, height: 31, width: 65),
                  SizedBox(width: 5),
                  Text(
                    title ?? "Start as a Rider",
                    style: TextStyle(
                      fontSize: 14,
                      decoration: TextDecoration.none,
                      fontWeight: FontWeight.w700,
                      color: hasColor == true ? kWhite : kPrimaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ChooseRideContainer2 extends StatelessWidget {
  final String? title, desc, image;
  final int? durationn;
  final double? imageSize, text2size;
  final bool? hasColor;
  final VoidCallback? ontap;
  const ChooseRideContainer2({
    super.key,
    this.title,
    this.desc,
    this.image,
    this.durationn,
    this.imageSize,
    this.hasColor = false,
    this.text2size,
    this.ontap,
  });
  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () async {
        await Future.delayed(const Duration(microseconds: 1000));
        if (ontap != null) ontap!();
      },
      duration: Duration(milliseconds: 300),
      child: Stack(
        children: [
          Animate(
            effects: [
              MoveEffect(
                begin: Offset(-100, 0),
                duration: Duration(milliseconds: durationn ?? 300),
                delay: Duration(milliseconds: 200),
              ),
            ],
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: hasColor == true
                    ? null
                    : Border.all(
                        color: kPrimaryColor.withOpacity(0.3),
                        width: 2,
                      ),
                color: hasColor == true ? kPrimaryColor : kWhite,
              ),
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (image != null)
                    CommonImageView(imagePath: image, height: 31, width: 65),
                  SizedBox(width: 5),
                  Text(
                    title ?? "Start as a Rider",
                    style: TextStyle(
                      fontSize: 14,
                      decoration: TextDecoration.none,
                      fontWeight: FontWeight.w700,
                      color: hasColor == true ? kWhite : kPrimaryColor,
                      // Replace with your font if needed
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
