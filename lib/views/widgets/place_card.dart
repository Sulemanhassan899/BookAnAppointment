import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:flutter/material.dart';

class PlaceCard extends StatelessWidget {
  const PlaceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Cover image ───────────────────────────────────────────────
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: Image.network(
              // Placeholder wellness/clinic interior image
              'https://images.unsplash.com/photo-1631217868264-e5b90bb7e133?w=800&q=80',
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 160,
                width: double.infinity,
                color: Colors.grey.shade200,
                child: const Icon(Icons.image_not_supported_outlined,
                    color: Colors.grey, size: 40),
              ),
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  height: 160,
                  width: double.infinity,
                  color: Colors.grey.shade100,
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              },
            ),
          ),

          // ── Content ───────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name + Verified badge
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextWidget(
                        text: "Lumina Wellness Center",
                        size: 18,
                        weight: FontWeight.w700,
                        color: kBlack,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: TextWidget(
                        text: "Verified",
                        size: 12,
                        color: Colors.green,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Description
                TextWidget(
                  text:
                      "Specializing in dermatological health and therapeutic aesthetics. "
                      "We combine clinical precision with a serene environment to provide "
                      "world-class medical experiences.",
                  size: 13,
                  color: kSubText,
                ),

                const SizedBox(height: 14),
                Divider(color: kBorderColor, height: 1),
                const SizedBox(height: 14),

                // Address
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.location_on_outlined,
                        color: kPrimaryColor, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextWidget(
                        text: "1221 Medical Plaza, Floor 4, New York, NY",
                        size: 13,
                        color: kSubText,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Website
                Row(
                  children: [
                    Icon(Icons.language_outlined,
                        color: kPrimaryColor, size: 18),
                    const SizedBox(width: 8),
                    TextWidget(
                      text: "www.lumina-wellness.com",
                      size: 13,
                      color: kPrimaryColor,
                      decoration: TextDecoration.underline,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}