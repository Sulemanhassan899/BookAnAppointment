import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/models/patient_history_model.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/history/history_widgets.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PatientHistoryDetailScreen extends StatelessWidget {
  final PatientHistory patient;
  const PatientHistoryDetailScreen({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kbackground,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // TOP BAR (unchanged)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Bounce(
                      onTap: () => Get.back(),
                      child: CommonImageView(
                        imagePath: Assets.imagesBackArrowAppbar,
                        height: 30,
                      ),
                    ),
                    const TextWidget(
                      text: "Patient History",
                      size: 18,
                      weight: FontWeight.w700,
                      color: kBlack,
                    ),
                    const SizedBox(width: 30),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: Gap(20)),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ProfileCard(patient: patient),
              ),
            ),

            const SliverToBoxAdapter(child: Gap(16)),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: StatsRow(patient: patient),
              ),
            ),

            const SliverToBoxAdapter(child: Gap(20)),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const TextWidget(
                      text: "VISIT HISTORY",
                      size: 14,
                      weight: FontWeight.w700,
                      color: kBlacklightColor,
                    ),

                    VisitCountBadge(count: patient.totalVisits),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: Gap(12)),

            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, i) => Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                  child: VisitCard(
                    visit: patient.visits[i],
                    visitNumber: patient.totalVisits - i,
                  ),
                ),
                childCount: patient.visits.length,
              ),
            ),

            const SliverToBoxAdapter(child: Gap(30)),
          ],
        ),
      ),
    );
  }
}
