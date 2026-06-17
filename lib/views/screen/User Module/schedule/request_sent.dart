import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/custom_appbar.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class RequestSentScreen extends StatelessWidget {
  final Map<String, dynamic> appointmentData;

  const RequestSentScreen({super.key, required this.appointmentData});

  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      backgroundColor: kbackground,
      appBar: CustomAppBarSimpleGreen(title: "Request Send "),


      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Gap(40),
            const Icon(Icons.check_circle, color: Colors.green, size: 80),
            const Gap(20),
            const TextWidget(
              text: "Request Send",
              size: 24,
              weight: FontWeight.bold,
            ),
            const Gap(10),
            const TextWidget(
              text: "Your request has been sent successfully",
              size: 14,
              color: Colors.grey,
            ),
            const Gap(30),

            // Status Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: kWhite,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const TextWidget(
                        text: "STATUS",
                        size: 12,
                        color: Colors.grey,
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const TextWidget(
                          text: "● PENDING",
                          size: 12,
                          color: Colors.orange,
                          weight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Gap(15),
                  Row(
                    children: [
                      CommonImageView(
                        imagePath: Assets.imagesUpload,
                        height: 50,
                      ),
                      const Gap(15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextWidget(
                            text: appointmentData['doctorName'],
                            size: 16,
                            weight: FontWeight.bold,
                          ),
                          TextWidget(
                            text: appointmentData['specialty'],
                            size: 12,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Gap(20),
                  Row(
                    children: [
                      Expanded(
                        child: _infoBox("Date", appointmentData['date']),
                      ),
                      const Gap(10),
                      Expanded(
                        child: _infoBox("Time", appointmentData['time']),
                      ),
                    ],
                  ),
                  const Gap(15),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.info_outline,
                          size: 16,
                          color: Colors.orange,
                        ),
                        const Gap(5),
                        Expanded(
                          child: TextWidget(
                            text:
                                "Waiting for provider approval. You will receive a notification once ${appointmentData['doctorName']} reviews your request.",
                            size: 11,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoBox(String title, String value) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade200),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(text: title, size: 10, color: Colors.grey),
        TextWidget(text: value, size: 14, weight: FontWeight.w600),
      ],
    ),
  );
}
