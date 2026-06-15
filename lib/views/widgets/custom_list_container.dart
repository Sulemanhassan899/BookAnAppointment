import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

class ListContiner extends StatelessWidget {
  final String? Text;
  final String imageUrl;

  const ListContiner({super.key, this.Text, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0), // Add border radius

        border: Border.all(color: kSecondaryColor),
      ),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Post Header
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 20),
            child: Row(
              mainAxisAlignment:
                  MainAxisAlignment.start, // Center the content horizontally

              children: [
                CommonImageView(imagePath: imageUrl, height: 48, width: 65),
                Gap(20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: TextWidget(
                    text: Text ?? "No Title",
                    size: 16,
                    weight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // Post Text

          // Post Image
        ],
      ),
    );
  }
}
