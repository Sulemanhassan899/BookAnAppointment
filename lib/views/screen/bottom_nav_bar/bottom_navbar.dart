import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:appointment_booking/constants/all_colors.dart';

// Screens
import 'package:appointment_booking/views/screen/User Module/home/home_dashboard.dart';
import 'package:appointment_booking/views/screen/User Module/schedule/schedule_dashboard.dart';
import 'package:appointment_booking/views/screen/User Module/status/status_dashboard.dart';
import 'package:appointment_booking/views/screen/User Module/setting/profile_main.dart';

class BottomNavBar extends StatefulWidget {
  static String routeName = "/BottomNavBar";

  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    currentIndex = Get.arguments ?? 0;
  }

  // ─────────────────────────────────────────────
  // SCREENS
  // ─────────────────────────────────────────────
  final List<Widget> screens = [
    UserDashboardScreen(),
    ScheduleDashboardScreen(),
    StatusDashboardScreen(),
    SettingMainScreen(),
  ];

  // ─────────────────────────────────────────────
  // TABS (ICONS ONLY)
  // ─────────────────────────────────────────────
  final List<_TabItem> tabs = const [
    _TabItem(Icons.home_rounded, "Home"),
    _TabItem(Icons.calendar_month_rounded, "Schedule"),
    _TabItem(Icons.bar_chart_rounded, "Status"),
    _TabItem(Icons.person_rounded, "Profile"),
  ];

  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      backgroundColor: kbackground,
      body: IndexedStack(index: currentIndex, children: screens),

      // ─────────────────────────────────────────────
      // CUSTOM BOTTOM NAV UI
      // ─────────────────────────────────────────────
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: kWhite,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 18,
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
                  onTap: () => setState(() => currentIndex = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? kPrimaryColor.withOpacity(0.12)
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
                            fontSize: 11,
                            color: selected ? kPrimaryColor : Colors.grey,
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
