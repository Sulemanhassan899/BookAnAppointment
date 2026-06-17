// lib/views/screen/Service_Provider_Module/appointments/appointment_dashboard_screen.dart

import 'package:appointment_booking/utils/demo_list.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/appointments/add_appointment_screen.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/appointments/appointment_card.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/appointments/appointment_widgets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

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

  String _selectedLocation = "All locations";
  DateTime _selectedDate = DateTime.now();

  // ── Live list — starts from demo data, grows when user adds ──────────────
  late List<PatientAppointment> _appointments;

  final List<Map<String, String>> _locationFilters = [
    {"label": "All locations"},
    {"label": "My Home"},
    {"label": "PAF Hospital"},
  ];

  @override
  void initState() {
    super.initState();
    // Copy demo list so we can mutate it
    _appointments = List.from(allAppointments);

    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // ── Called from AddAppointmentScreen via callback ─────────────────────────
  void _onAppointmentCreated(PatientAppointment newItem) {
    setState(() {
      _appointments.insert(0, newItem); // newest on top
    });
  }

  // ── Filter ────────────────────────────────────────────────────────────────
  List<PatientAppointment> _filter(String tab) {
    final byLocation = _selectedLocation == "All locations"
        ? _appointments
        : _appointments
              .where((e) => e.clinicLocation == _selectedLocation)
              .toList();
    return byLocation.where((e) => e.status == tab).toList();
  }

  int _countForLocation(String label) {
    if (label == "All locations") return _appointments.length;
    return _appointments.where((e) => e.clinicLocation == label).length;
  }

  // ── Tab accent colors ─────────────────────────────────────────────────────
  Color _tabColor(int index) {
    switch (index) {
      case 0:
        return Colors.green;
      case 1:
        return Colors.blue;
      case 2:
        return Colors.orange;
      case 3:
        return Colors.purple;
      default:
        return kPrimaryColor;
    }
  }

  // ── Per-tab sliver list ───────────────────────────────────────────────────
  Widget _buildSliverList(String tab) {
    final data = _filter(tab);
    final color = _tabColor(_tabController.index);

    if (data.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.calendar_today_outlined,
                size: 48,
                color: Colors.grey.shade300,
              ),
              const Gap(12),
              Text(
                "No appointments",
                style: TextStyle(
                  color: Colors.grey.shade400,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Gap(6),
              Text(
                "Tap + New Appointment to add one",
                style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
              ),
            ],
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.all(12),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, i) => AppointmentCard(item: data[i], statusColor: color),
          childCount: data.length,
        ),
      ),
    );
  }

  Widget _tabView(String tab) {
    return CustomScrollView(
      key: ValueKey(tab),
      physics: const BouncingScrollPhysics(),
      slivers: [_buildSliverList(tab)],
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentColor = _tabColor(_tabController.index);

    return Scaffold(
      backgroundColor: kbackground,

      // ── FAB ────────────────────────────────────────────────────────────
      floatingActionButton: AddAppointmentFAB(
        onTap: () => Get.to(
          () =>
              AddAppointmentScreen(onAppointmentCreated: _onAppointmentCreated),
          transition: Transition.cupertino,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── Header ───────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                  const Gap(16),
                ],
              ),
            ),
          ),

          // ── Location filter ──────────────────────────────────────────
          SliverPersistentHeader(
            pinned: false,
            delegate: LocationFilterDelegate(
              locationFilters: _locationFilters,
              selectedLocation: _selectedLocation,
              countForLocation: _countForLocation,
              onLocationSelected: (loc) =>
                  setState(() => _selectedLocation = loc),
            ),
          ),

          const SliverToBoxAdapter(child: Gap(10)),

          // ── Pinned tab bar ───────────────────────────────────────────
          SliverPersistentHeader(
            pinned: true,
            delegate: TabBarDelegate(
              TabBar(
                controller: _tabController,
                isScrollable: false,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                indicator: BoxDecoration(
                  color: currentColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(30),
                ),
                labelColor: currentColor,
                unselectedLabelColor: kBlacklightColor,
                tabs: const [
                  Tab(text: "Today"),
                  Tab(text: "This Week"),
                  Tab(text: "This Month"),
                  Tab(text: "Upcoming"),
                ],
              ),
            ),
          ),

          // ── Tab content ──────────────────────────────────────────────
          SliverFillRemaining(
            child: TabBarView(
              controller: _tabController,
              physics: const BouncingScrollPhysics(),
              children: [
                _tabView("Today"),
                _tabView("This Week"),
                _tabView("This Month"),
                _tabView("Upcoming"),
              ],
            ),
          ),

          const SliverToBoxAdapter(child: Gap(10)),
        ],
      ),
    );
  }
}
