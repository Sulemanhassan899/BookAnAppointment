import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/category_section.dart';
import 'package:appointment_booking/views/screen/User%20Module/home/appointment_detail/appointment_detail.dart';
import 'package:appointment_booking/views/widgets/custom_appbar.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class UserDashboardScreen extends StatefulWidget {
  const UserDashboardScreen({super.key});

  @override
  State<UserDashboardScreen> createState() => _UserDashboardScreenState();
}

class _UserDashboardScreenState extends State<UserDashboardScreen>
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
      case "today":
        return Colors.amber;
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
    },

    // ================= SALONS =================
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
    },

    // ================= THERAPY =================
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
    },

    // ================= CLINICS =================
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
    },

    // ================= VETERINARY =================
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
                crossAxisAlignment: CrossAxisAlignment.start,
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
                      setState(() {
                        selectedCategory = index;
                      });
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
                      fontSize: 13,
                    ),
                    unselectedLabelStyle: const TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                    splashFactory: NoSplash.splashFactory,
                    overlayColor: MaterialStateProperty.all(Colors.transparent),
                    tabs: const [
                      Tab(text: "Today"),
                      Tab(text: "Upcoming"),
                      Tab(text: "Missed"),
                      Tab(text: "Completed"),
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
                _buildList("Today"),
                _buildList("Upcoming"),
                _buildList("Missed"),
                _buildList("Completed"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(String type) {
    final statusColor = _getStatusColor(type);

    final categoryName = [
      "Clinics",
      "Salons",
      "Therapy",
      "Dental",
      "Veterinary",
    ][selectedCategory];

    final filteredData = dummyData
        .where((item) => item["category"] == categoryName)
        .toList();

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: filteredData.length,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        final item = filteredData[index];

        return Bounce(
          duration: const Duration(milliseconds: 120),
          scaleFactor: 0.95,
          onTap: () {
            Get.to(
              () => EventDetailScreen(
                event: {
                  "clinicName": item["clinic"],
                  "doctorName": item["doctor"],
                  "slotTime": item["time"],
                  "date": "11 June 2026",
                  "rating": 4.5,
                  "status": type.toLowerCase(),
                  "bookingStatus": "approved",
                  "bookingSummary": "General consultation booked.",
                  "clinicSummary": "Premium clinic with modern facilities.",
                  "doctorSummary": "Experienced specialist doctor.",
                  "feeToPay": type == "Today" ? 2000 : 0,
                  "feePaid": type == "Completed" ? 2000 : 0,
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
                    const SizedBox(height: 4),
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
                  child: TextWidget(text: type, size: 12, color: statusColor),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
