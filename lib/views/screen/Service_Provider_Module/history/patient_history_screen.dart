// lib/views/screen/Service_Provider_Module/appointments/patient_history_screen.dart

import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/models/patient_history_model.dart';
import 'package:appointment_booking/utils/demo_list.dart';

import 'package:appointment_booking/views/screen/Service_Provider_Module/history/patient_history_detail_screen.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/custom_textfield.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class HistoryDashboardScreen extends StatefulWidget {
  const HistoryDashboardScreen({super.key});

  @override
  State<HistoryDashboardScreen> createState() => _HistoryDashboardScreenState();
}

class _HistoryDashboardScreenState extends State<HistoryDashboardScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  String _query = "";

  @override
  void initState() {
    super.initState();
    _searchCtrl.addListener(() {
      setState(() => _query = _searchCtrl.text.trim().toLowerCase());
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<PatientHistory> get _filtered {
    if (_query.isEmpty) return allPatientHistory;
    return allPatientHistory.where((p) {
      return p.name.toLowerCase().contains(_query) ||
          p.phone.toLowerCase().contains(_query) ||
          p.email.toLowerCase().contains(_query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;

 
    return Scaffold(
      backgroundColor: kbackground,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top bar ──────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextWidget(
                    text: "Patient History",
                    size: 18,
                    weight: FontWeight.w700,
                    color: kBlack,
                  ),
                ],
              ),
            ),

            const Gap(16),

            // ── Search bar ───────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: _searchCtrl, // ← named controller
                      isExpanded: true,
                      hintText: "Search by name, phone or email…",
                      labelText: 'Search',
                      lableColor: kBlack,
                      havePrefixIcon: true,
                      preffixWidget: CommonImageView(
                        imagePath: Assets.imagesSeachGrey,
                        height: 20,
                      ),
                      backgroundColor: kWhite,
                      filled: true,
                      bottom: 0,
                    ),
                  ),
                  if (_query.isNotEmpty)
                    Bounce(
                      onTap: () => _searchCtrl.clear(),
                      child: Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: Icon(
                          Icons.close,
                          color: kBlacklightColor,
                          size: 18,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            const Gap(20),

            // ── Result count ─────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  TextWidget(
                    text:
                        "${filtered.length} Patient${filtered.length == 1 ? '' : 's'} found",
                    size: 14,
                    color: kBlacklightColor,
                    weight: FontWeight.w600,
                  ),
                ],
              ),
            ),

            const Gap(16),

            // ── List ─────────────────────────────────────────────────────
            Expanded(
              child: filtered.isEmpty
                  ? _EmptyState(query: _query)
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                      physics: const BouncingScrollPhysics(),
                      itemCount: filtered.length,
                      itemBuilder: (context, i) =>
                          _PatientHistoryCard(patient: filtered[i]),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _PatientHistoryCard
// ─────────────────────────────────────────────────────────────────────────────
class _PatientHistoryCard extends StatelessWidget {
  final PatientHistory patient;
  const _PatientHistoryCard({required this.patient});

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () => Get.to(
        () => PatientHistoryDetailScreen(patient: patient),
        transition: Transition.cupertino,
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: kWhite,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: kBorderColor.withOpacity(0.4)),
        ),
        child: Row(
          children: [
            // Avatar circle
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: kPrimaryColor.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: TextWidget(
                text: patient.name.isNotEmpty
                    ? patient.name[0].toUpperCase()
                    : "?",
                size: 20,
                weight: FontWeight.w700,
                color: kPrimaryColor,
              ),
            ),

            const Gap(14),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget(
                    text: patient.name,
                    size: 15,
                    weight: FontWeight.w700,
                    color: kBlack,
                  ),
                  const Gap(6),
                  _InfoRow(icon: Icons.phone_outlined, text: patient.phone),
                  const Gap(6),
                  _InfoRow(icon: Icons.email_outlined, text: patient.email),
                  const Gap(6),
                ],
              ),
            ),

            const Gap(8),

            // Visit count badge + chevron
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: kPrimaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: TextWidget(
                    text:
                        "${patient.totalVisits} visit${patient.totalVisits == 1 ? '' : 's'}",

                    size: 12,
                    color: kPrimaryColor,
                    weight: FontWeight.w600,
                    textOverflow: TextOverflow.ellipsis,
                  ),
                ),
                const Gap(10),

                TextWidget(
                  text: "Last: ${patient.lastVisitDate}",

                  size: 12,

                  weight: FontWeight.w600,
                  textOverflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: kBlacklightColor),
        const Gap(5),
        Expanded(
          child: TextWidget(
            text: text,
            size: 14,
            color: kBlacklightColor,
            weight: FontWeight.w400,
            textOverflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String query;
  const _EmptyState({required this.query});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.person_search_outlined,
            size: 56,
            color: Colors.grey.shade300,
          ),
          const Gap(14),
          Text(
            query.isEmpty
                ? "No patient history yet"
                : "No results for \"$query\"",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade400,
            ),
          ),
          const Gap(6),
          Text(
            "Try a different name, phone or email",
            style: TextStyle(fontSize: 12, color: Colors.grey.shade400),
          ),
        ],
      ),
    );
  }
}
