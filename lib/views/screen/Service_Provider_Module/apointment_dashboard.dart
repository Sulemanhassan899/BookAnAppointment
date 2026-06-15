import 'package:appointment_booking/views/screen/Service_Provider_Module/appointments/appointment_card.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/models/patient_appointment.dart';
import 'package:appointment_booking/views/widgets/custom_appbar.dart';
import 'package:appointment_booking/views/widgets/weekly_calender.dart';

class AppoitmentDashboardScreen extends StatefulWidget {
  const AppoitmentDashboardScreen({super.key});

  @override
  State<AppoitmentDashboardScreen> createState() =>
      _AppoitmentDashboardScreenState();
}

class _AppoitmentDashboardScreenState extends State<AppoitmentDashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  DateTime _selectedDate = DateTime.now();

  final List<PatientAppointment> allAppointments = [
    PatientAppointment(
      time: "21:30 - 22:00",
      clinicLocation: "My Home",
      patientName: "Yafrah Naveed",
      contact: "03333337928",
      note: "asdfasdfasdfasdfasdfasdf",
      status: "Accepted",
      bill: "Paid",
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<PatientAppointment> _filter(String tab) {
    switch (tab) {
      case "Today":
        return allAppointments.where((e) => e.status == "Accepted").toList();
      case "Upcoming":
        return allAppointments.where((e) => e.status == "Upcoming").toList();
      case "Missed":
        return allAppointments.where((e) => e.status == "Missed").toList();
      case "Completed":
        return allAppointments.where((e) => e.status == "Completed").toList();
      default:
        return allAppointments;
    }
  }

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case "accepted":
        return Colors.orange;
      case "upcoming":
        return Colors.blue;
      case "missed":
        return Colors.red;
      case "completed":
        return Colors.green;
      default:
        return kPrimaryColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kbackground,

      body: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          // ─────────────────────────────
          // HEADER APP BAR
          // ─────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  const CustomAppBar(
                    showWelcomeText: true,
                    showUserName: true,
                    welcomeText: 'Welcome Back!',
                    userName: 'Clinic Name',
                    showNotificationButton: true,
                  ),
                  const Gap(10),
                  WeeklyCalendar(
                    selectedDate: _selectedDate,
                    onDateSelected: (d) => setState(() => _selectedDate = d),
                  ),
                  const Gap(10),
                ],
              ),
            ),
          ),

          // ─────────────────────────────
          // PINNED TAB BAR
          // ─────────────────────────────
          SliverPersistentHeader(
            pinned: true,
            delegate: _TabBarDelegate(
              TabBar(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                controller: _tabController,
                indicator: BoxDecoration(
                  color: kPrimaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(30),
                ),
                labelColor: kPrimaryColor,
                unselectedLabelColor: kBlacklightColor,
                tabs: const [
                  Tab(text: "Today"),
                  Tab(text: "Upcoming"),
                  Tab(text: "Missed"),
                  Tab(text: "Completed"),
                ],
              ),
            ),
          ),

          // ─────────────────────────────
          // TAB CONTENT (ANIMATED)
          // ─────────────────────────────
          SliverFillRemaining(
            child: AnimatedBuilder(
              animation: _tabController,
              builder: (context, _) {
                return _AnimatedTabView(
                  index: _tabController.index,
                  children: [
                    _buildList("Today"),
                    _buildList("Upcoming"),
                    _buildList("Missed"),
                    _buildList("Completed"),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(String tab) {
    final data = _filter(tab);
    final statusColor = _statusColor(tab);

    if (data.isEmpty) {
      return const Center(child: Text("No appointments"));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: data.length,
      itemBuilder: (context, index) {
        return AppointmentCard(item: data[index], statusColor: statusColor);
      },
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  _TabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: kbackground, child: tabBar);
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}

class _AnimatedTabView extends StatelessWidget {
  final int index;
  final List<Widget> children;

  const _AnimatedTabView({required this.index, required this.children});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: List.generate(children.length, (i) {
        final active = i == index;

        return IgnorePointer(
          ignoring: !active,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 250),
            opacity: active ? 1 : 0,
            child: AnimatedSlide(
              duration: const Duration(milliseconds: 250),
              offset: active ? Offset.zero : const Offset(0.1, 0),
              child: children[i],
            ),
          ),
        );
      }),
    );
  }
}
