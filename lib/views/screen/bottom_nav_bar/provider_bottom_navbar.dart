import 'package:appointment_booking/views/screen/Service_Provider_Module/appointments/apointment_dashboard.dart'
    hide Scaffold;
import 'package:appointment_booking/views/screen/Service_Provider_Module/history/patient_history_screen.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/home/provider_dashboard.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/setting/profile_main.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:appointment_booking/constants/all_colors.dart';

import 'package:appointment_booking/views/screen/User Module/schedule/schedule_dashboard.dart';
import 'package:appointment_booking/views/screen/User Module/status/status_dashboard.dart';
import 'package:appointment_booking/views/screen/User Module/setting/profile_main.dart';

class ProviderBottomNavBar extends StatefulWidget {
  static String routeName = "/ProviderBottomNavBar";

  const ProviderBottomNavBar({super.key});

  @override
  State<ProviderBottomNavBar> createState() => _ProviderBottomNavBarState();
}

class _ProviderBottomNavBarState extends State<ProviderBottomNavBar> {
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    currentIndex = Get.arguments ?? 0;
  }

  // Screens
  final List<Widget> screens = [
    ProviderDashboardScreen(),
    AppoitmentDashboardScreen(),
    HistoryDashboardScreen(),
    ProviderSettingMainScreen(),
  ];

  // ✅ ICONS instead of images
  final List<_TabItem> tabs = const [
    _TabItem(Icons.home_rounded, "Home"),
    _TabItem(Icons.calendar_month_rounded, "Appointment"),
    _TabItem(Icons.history, "History"),
    _TabItem(Icons.person_rounded, "Profile"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: screens),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: kWhite,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(tabs.length, (i) {
                final selected = i == currentIndex;

                return Bounce(
                  onTap: () {
                    setState(() => currentIndex = i);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? kPrimaryColor.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          tabs[i].icon,
                          size: selected ? 28 : 24,
                          color: selected ? kPrimaryColor : Colors.grey,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          tabs[i].label,
                          style: TextStyle(
                            color: selected ? kPrimaryColor : Colors.grey,
                            fontSize: 11,
                            fontWeight: selected
                                ? FontWeight.w700
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

/// ─────────────────────────────────────────────
/// TAB MODEL
/// ─────────────────────────────────────────────
class _TabItem {
  final IconData icon;
  final String label;

  const _TabItem(this.icon, this.label);
}
