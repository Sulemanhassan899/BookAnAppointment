import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/category_section.dart';
import 'package:appointment_booking/views/screen/User%20Module/status/status_detail/status_request.dart';
import 'package:appointment_booking/views/widgets/custom_appbar.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class StatusDashboardScreen extends StatefulWidget {
  const StatusDashboardScreen({super.key});

  @override
  State<StatusDashboardScreen> createState() => _StatusDashboardScreenState();
}

class _StatusDashboardScreenState extends State<StatusDashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  int selectedCategory = 0;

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

  Color _getStatusColor(String type) {
    switch (type.toLowerCase()) {
      case "pending":
        return Colors.amber;
      case "approved":
        return Colors.blue;
      case "missed":
        return Colors.red;
      case "rescheduled":
        return Colors.green;
      default:
        return kPrimaryColor;
    }
  }

  final List<Map<String, dynamic>> dummyData = [
    // ================= DENTAL =================
    {
      "title": "Dental Checkup",
      "time": "10:30 AM",
      "clinic": "City Dental Clinic",
      "doctor": "Dr. Ahmed",
      "category": "Dental",
    },
    {
      "title": "Root Canal Treatment",
      "time": "12:00 PM",
      "clinic": "Smile Care Dental",
      "doctor": "Dr. Sara",
      "category": "Dental",
    },
    {
      "title": "Teeth Whitening",
      "time": "02:00 PM",
      "clinic": "Bright Smile Clinic",
      "doctor": "Dr. Khan",
      "category": "Dental",
    },
    {
      "title": "Braces Adjustment",
      "time": "04:00 PM",
      "clinic": "Ortho Dental Center",
      "doctor": "Dr. Ali",
      "category": "Dental",
    }, // ================= SALONS =================
    {
      "title": "Hair Cut",
      "time": "11:00 AM",
      "clinic": "Style Salon",
      "doctor": "Stylist Zara",
      "category": "Salons",
    },
    {
      "title": "Hair Coloring",
      "time": "01:00 PM",
      "clinic": "Glam Studio",
      "doctor": "Stylist Ayesha",
      "category": "Salons",
    },
    {
      "title": "Beard Trim",
      "time": "03:00 PM",
      "clinic": "Men's Grooming Lounge",
      "doctor": "Stylist Bilal",
      "category": "Salons",
    },
    {
      "title": "Facial Treatment",
      "time": "05:00 PM",
      "clinic": "Glow Beauty Salon",
      "doctor": "Beautician Sana",
      "category": "Salons",
    }, // ================= THERAPY =================
    {
      "title": "Physiotherapy Session",
      "time": "09:00 AM",
      "clinic": "Rehab Care Center",
      "doctor": "Dr. Usman",
      "category": "Therapy",
    },
    {
      "title": "Back Pain Therapy",
      "time": "10:45 AM",
      "clinic": "Healing Hands Clinic",
      "doctor": "Dr. Fatima",
      "category": "Therapy",
    },
    {
      "title": "Mental Health Session",
      "time": "01:30 PM",
      "clinic": "MindCare Center",
      "doctor": "Dr. Ali",
      "category": "Therapy",
    },
    {
      "title": "Stress Relief Therapy",
      "time": "04:15 PM",
      "clinic": "Relax Therapy Hub",
      "doctor": "Dr. Sara",
      "category": "Therapy",
    }, // ================= CLINICS =================
    {
      "title": "General Checkup",
      "time": "08:30 AM",
      "clinic": "City Clinic",
      "doctor": "Dr. Khan",
      "category": "Clinics",
    },
    {
      "title": "Flu Consultation",
      "time": "11:15 AM",
      "clinic": "Health First Clinic",
      "doctor": "Dr. Ahmed",
      "category": "Clinics",
    },
    {
      "title": "Blood Pressure Check",
      "time": "02:30 PM",
      "clinic": "Wellness Clinic",
      "doctor": "Dr. Ali",
      "category": "Clinics",
    },
    {
      "title": "Fever Treatment",
      "time": "05:30 PM",
      "clinic": "Care Medical Center",
      "doctor": "Dr. Sara",
      "category": "Clinics",
    }, // ================= VETERINARY =================
    {
      "title": "Dog Vaccination",
      "time": "09:30 AM",
      "clinic": "Pet Care Clinic",
      "doctor": "Dr. Ayesha",
      "category": "Veterinary",
    },
    {
      "title": "Cat Checkup",
      "time": "12:30 PM",
      "clinic": "Happy Pets Clinic",
      "doctor": "Dr. Usman",
      "category": "Veterinary",
    },
    {
      "title": "Pet Surgery Consultation",
      "time": "02:45 PM",
      "clinic": "Animal Care Hospital",
      "doctor": "Dr. Khan",
      "category": "Veterinary",
    },
    {
      "title": "Dog Grooming",
      "time": "05:00 PM",
      "clinic": "Pet Groom Studio",
      "doctor": "Groomer Ali",
      "category": "Veterinary",
    },
  ];

  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      backgroundColor: kbackground,

      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const CustomAppBar(
                    showWelcomeText: true,
                    showUserName: true,
                    welcomeText: "Welcome Back!",
                    userName: "User Dashboard",
                    showNotificationButton: true,
                  ),
                  const Gap(20),

                  CategoriesSection(
                    onCategoryChanged: (index) {
                      setState(() => selectedCategory = index);
                    },
                  ),

                  const Gap(20),

                  TabBar(
                    controller: _tabController,
                    indicator: BoxDecoration(
                      color: kPrimaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    labelColor: kPrimaryColor,
                    unselectedLabelColor: kBlacklightColor,
                    labelStyle: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                    unselectedLabelStyle: const TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                    splashFactory: NoSplash.splashFactory,
                    overlayColor: MaterialStateProperty.all(Colors.transparent),
                    tabs: const [
                      Tab(text: "Pending"),
                      Tab(text: "Approved"),
                      Tab(text: "Missed"),
                      Tab(text: "Rescheduled"),
                    ],
                  ),
                ],
              ),
            ),
          ),

          SliverFillRemaining(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildList("pending"),
                _buildList("approved"),
                _buildList("missed"),
                _buildList("rescheduled"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  int _activeCount(String status) {
    switch (status) {
      case "approved":
        return 4;
      case "rescheduled":
        return 3;
      case "missed":
        return 2;
      case "pending":
      default:
        return 1;
    }
  }

  Widget _buildList(String status) {
    final categoryName = [
      "Clinics",
      "Salons",
      "Therapy",
      "Dental",
      "Veterinary",
    ][selectedCategory];

    final filteredData = dummyData
        .where((e) => e["category"] == categoryName)
        .toList();

    final statusColor = _getStatusColor(status);

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: filteredData.length,
      itemBuilder: (context, index) {
        final item = filteredData[index];

        return Bounce(
          onTap: () {
            Get.to(
              () => RequestStatusScreen(
                event: {
                  "doctorName": item["doctor"],
                  "slotTime": item["time"], // ← TIME passed
                  "date": "June 13, 2026", // ← DATE passed
                  "status": status, // ← STATUS passed
                },
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kWhite,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      text: item["title"],
                      size: 14,
                      weight: FontWeight.w600,
                    ),
                    TextWidget(
                      text: item["time"],
                      size: 12,
                      color: kBlacklightColor,
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: TextWidget(text: status, size: 12, color: statusColor),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
