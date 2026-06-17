import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/models/status_card_model.dart';
import 'package:appointment_booking/utils/demo_list.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_appbar.dart';
import 'package:appointment_booking/views/widgets/custom_textfield.dart';
import 'package:appointment_booking/views/widgets/dashboard_stat_grid.dart';
import 'package:appointment_booking/views/widgets/insights_widget.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:appointment_booking/views/widgets/social_icons_row.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProviderDashboardScreen extends StatefulWidget {
  const ProviderDashboardScreen({super.key});

  @override
  State<ProviderDashboardScreen> createState() =>
      _ProviderDashboardScreenState();
}

class _ProviderDashboardScreenState extends State<ProviderDashboardScreen> {


  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      backgroundColor: kbackground,

      body: AnimatedListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const CustomAppBar(
            showWelcomeText: true,
            showUserName: true,
            welcomeText: 'Welcome Back!',
            userName: 'Clinic Name',
            showNotificationButton: true,
          ),

          const Gap(20),

          // ─────────────────────────────────────────────
          // PUBLIC BOOKING LINK CARD
          // ─────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: kBorderColor),
              borderRadius: BorderRadius.circular(12),
              color: kWhite,
              boxShadow: [
                BoxShadow(
                  color: kBlack.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextField(
                  readOnly: true,
                  isExpanded: true,
                  hintText: 'URL',
                  labelText: 'Public Booking Link',
                  lableColor: kBlack,
                  haveSuffixIcon: true,
                  suffixWidget: CommonImageView(
                    imagePath: Assets.imagesShare,
                    height: 20,
                  ),
                  backgroundColor: kWhite,
                  filled: true,
                  bottom: 0,
                ),

                const Gap(16),

                Row(
                  children: [
                    Expanded(
                      child: MyButton(
                        backgroundColor: kPrimaryColor,
                        radius: 8,
                        mBottom: 0,
                        onTap: () {},
                        buttonText: 'Copy',
                      ),
                    ),
                    const Gap(10),
                    Expanded(
                      child: MyButton(
                        backgroundColor: kWhite,
                        fontColor: kBlack,
                        outlineColor: kBlack,
                        radius: 8,
                        mBottom: 0,
                        onTap: () {},
                        buttonText: 'Open Page',
                      ),
                    ),
                  ],
                ),

                const Gap(16),

                const TextWidget(text: 'Other Pages'),

                const Gap(8),

                SocialRow(
                  items: [
                    SocialItem(image: Assets.imagesFacebook, onTap: () {}),
                    SocialItem(image: Assets.imagesInstagram, onTap: () {}),
                    SocialItem(image: Assets.imagesLinkedin, onTap: () {}),
                    SocialItem(image: Assets.imagesWhatsapp, onTap: () {}),
                    SocialItem(image: Assets.imagesQr, onTap: () {}),
                  ],
                ),
              ],
            ),
          ),

          const Gap(30),

          UnifiedOverviewGrid(
            title: "Appointments Overview",
            subtitle:
                "Quick snapshot of bookings across today, this week, and this month.",
            headerIcon: Icons.bar_chart_rounded,
            headerColor: kPrimaryColor,
            items: appointmentStats
                .map(
                  (stat) => OverviewCardModel(
                    title: stat.title,
                    subtitle: stat.subtitle ?? '',
                    icon: stat.icon,
                    color: stat.color,
                    count: stat.count,
                  ),
                )
                .toList(),
          ),

          const Gap(24),

          // ─────────────────────────────────────────────
          // COLLECTION GRID
          // ─────────────────────────────────────────────
          UnifiedOverviewGrid(
            title: "Collection",
            subtitle:
                "Totals use the net paid amount from the latest saved payment.",
            headerIcon: Icons.payments_outlined,
            headerColor: const Color(0xFF2ECC71),
            items: collectionStats
                .map(
                  (stat) => OverviewCardModel(
                    title: stat.title,
                    subtitle: 'Net paid amount',
                    icon: stat.icon,
                    color: stat.color,
                    amount: stat.amount,
                    currencySymbol: "PKR ",
                    dateRange: stat.trailingText,
                  ),
                )
                .toList(),
          ),

          const Gap(24),
          InsightsWidget(
            type: ChartType.bar,
            title: "Revenue",
            subtitle: "This Month",
            icon: Icons.bar_chart,
            iconColor: Colors.blue,
          ),
          const Gap(24),

          InsightsWidget(
            type: ChartType.pie,
            title: "Slot Utilization",
            subtitle: "This Month",
            icon: Icons.pie_chart,
            iconColor: kgreenColor,
          ),
          const Gap(24),
        ],
      ),
    );
  }
}
