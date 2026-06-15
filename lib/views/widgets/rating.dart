import 'package:flutter/material.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_animated_row.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

class Rating extends StatelessWidget {
  final String ratingText;
  final double progressValue;
  final String percentageText;

  const Rating({
    super.key,
    required this.ratingText,
    required this.progressValue,
    required this.percentageText,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedColumn(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AnimatedRow(
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 10,
          children: [
            AnimatedRow(
              children: [
                TextWidget(
                  text: ratingText,
                  size: 16,
                  paddingTop: 3,
                  weight: FontWeight.w400,
                  color: kSubText,
                ),
                Icon(Icons.star_rate_rounded, color: kYellowColor, size: 24),
              ],
            ),
            SizedBox(
              width: 200,
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: progressValue),
                duration: Duration(seconds: 1),
                builder: (context, value, child) {
                  return LinearProgressIndicator(
                    borderRadius: BorderRadius.circular(10),
                    value: value,
                    backgroundColor: kBorderColor,
                    valueColor: AlwaysStoppedAnimation<Color>(kPrimaryColor),
                  );
                },
              ),
            ),
            TextWidget(
              text: percentageText,
              size: 16,
              weight: FontWeight.w400,
              color: kSubText,
            ),
          ],
        ),
      ],
    );
  }
}

class RatingList extends StatefulWidget {
  final List<Map<String, dynamic>> ratings;

  const RatingList({super.key, required this.ratings});

  @override
  _RatingListState createState() => _RatingListState();
}

class _RatingListState extends State<RatingList>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Future.delayed(Duration(milliseconds: 200), () {
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: widget.ratings.map((rating) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      TextWidget(
                        text: rating['stars'].toString(),
                        size: 12,
                        weight: FontWeight.w500,
                        color: kSubText,
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.star_rate_rounded,
                        color: kYellowColor,
                        size: 16,
                      ),
                    ],
                  ),
                  Container(
                    width: 120,
                    height: 3,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: AnimatedBuilder(
                      animation: _animation,
                      builder: (context, child) {
                        return LinearProgressIndicator(
                          borderRadius: BorderRadius.circular(10),
                          value: rating['progress'] * _animation.value,
                          backgroundColor: kBorderColor,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            kPrimaryColor,
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(
                    width: 30, // Ensures alignment of percentages
                    child: TextWidget(
                      text: "${rating['percentage']}%",
                      size: 12,
                      weight: FontWeight.w500,
                      color: kSubText,
                      textAlign: TextAlign.right, // Aligns numbers correctly
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
