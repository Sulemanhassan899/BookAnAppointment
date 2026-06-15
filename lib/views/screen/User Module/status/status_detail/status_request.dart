// import 'package:appointment_booking/constants/all_colors.dart';
// import 'package:appointment_booking/views/widgets/text_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:gap/gap.dart';

// class RequestStatusScreen extends StatelessWidget {
//   final Map<String, dynamic> event;

//   const RequestStatusScreen({super.key, required this.event});

//   @override
//   Widget build(BuildContext context) {
//     final String status = event["status"].toString().toLowerCase();

//     final int activeCount = _getActiveCount(status);
//     final List<Map<String, dynamic>> timeline = _buildTimeline(status);

//     return Scaffold(
//       backgroundColor: kbackground,
//       appBar: AppBar(title: const Text("Appointment Status")),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             // ================= HEADER =================
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: kWhite,
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                         width: 60,
//                         height: 60,
//                         color: Colors.grey.shade200,
//                       ),
//                       const Gap(15),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           TextWidget(
//                             text: event["doctorName"],
//                             size: 16,
//                             weight: FontWeight.bold,
//                           ),
//                           TextWidget(
//                             text:
//                                 "Chief of Surgery • Cardiovascular Specialist",
//                             size: 12,
//                             color: kBlacklightColor,
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                   const Gap(20),
//                   Row(
//                     children: [
//                       Expanded(child: _infoBox("DATE", event["date"])),
//                       const Gap(10),
//                       Expanded(child: _infoBox("TIME", event["slotTime"])),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             const Gap(20),

//             // ================= TIMELINE =================
//             Column(
//               children: List.generate(timeline.length, (index) {
//                 final item = timeline[index];

//                 return _timelineItem(
//                   item["title"],
//                   item["time"],
//                   item["desc"],
//                   index < activeCount,
//                   index,
//                   activeCount,
//                   isLast: index == timeline.length - 1,
//                 );
//               }),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ================= ACTIVE COUNT =================
//   int _getActiveCount(String status) {
//     switch (status) {
//       case "pending":
//         return 1;
//       case "approved":
//         return 4;
//       case "missed":
//         return 2;
//       case "reschedule":
//         return 3;
//       default:
//         return 1;
//     }
//   }

//   // ================= TIMELINE DATA =================
//   List<Map<String, dynamic>> _buildTimeline(String status) {
//     return [
//       {
//         "title": _firstTitle(status),
//         "time": "Today, 09:45 AM",
//         "desc": _firstDesc(status),
//       },
//       {
//         "title": "Request Processed",
//         "time": "Oct 20, 02:15 PM",
//         "desc": "Doctor reviewed your request.",
//       },
//       {
//         "title": _thirdTitle(status),
//         "time": "Oct 19, 11:30 AM",
//         "desc": _thirdDesc(status),
//       },
//       {
//         "title": "Request Submitted",
//         "time": "Oct 19, 10:00 AM",
//         "desc": "Consultation request submitted.",
//       },
//     ];
//   }

//   // ================= FIRST ITEM =================
//   String _firstTitle(String status) {
//     switch (status) {
//       case "pending":
//         return "Appointment Pending";
//       case "approved":
//         return "Appointment Approved";
//       case "missed":
//         return "Appointment Pending";
//       case "reschedule":
//         return "Appointment Rescheduled";
//       default:
//         return "Appointment";
//     }
//   }

//   String _firstDesc(String status) {
//     switch (status) {
//       case "pending":
//         return "Your request is waiting for approval.";
//       case "approved":
//         return "Your appointment has been approved.";
//       case "missed":
//         return "Your appointment was missed.";
//       case "reschedule":
//         return "Reschedule request submitted.";
//       default:
//         return "";
//     }
//   }

//   // ================= THIRD ITEM (YOUR REQUESTED CHANGE) =================
//   String _thirdTitle(String status) {
//     if (status == "missed") return "Appointment Missed";
//     if (status == "reschedule") return "Appointment Rescheduled Requested";
//     return "Initial Review";
//   }

//   String _thirdDesc(String status) {
//     if (status == "missed") return "You missed your appointment slot.";
//     if (status == "reschedule") {
//       return "Reschedule request has been submitted.";
//     }
//     return "System validated patient details.";
//   }

//   // ================= UI =================
//   Widget _infoBox(String title, String value) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: kbackground,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           TextWidget(text: title, size: 10, color: kBlacklightColor),
//           TextWidget(text: value, size: 14, weight: FontWeight.w600),
//         ],
//       ),
//     );
//   }

//   // ================= TIMELINE ITEM (BLUE PROGRESS LINE FIXED) =================
//   Widget _timelineItem(
//     String title,
//     String time,
//     String desc,
//     bool isActive,
//     int index,
//     int activeCount, {
//     bool isLast = false,
//   }) {
//     final bool isCompleted = index < activeCount;

//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Column(
//           children: [
//             Icon(
//               isCompleted ? Icons.check_circle : Icons.circle,
//               color: isCompleted ? Colors.blue : Colors.grey.shade300,
//               size: 24,
//             ),

//             if (!isLast)
//               Container(
//                 width: 2,
//                 height: 60,
//                 color: isCompleted ? Colors.blue : Colors.grey.shade300,
//               ),
//           ],
//         ),

//         const Gap(15),

//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   TextWidget(
//                     text: title,
//                     size: 14,
//                     weight: FontWeight.bold,
//                     color: isCompleted ? Colors.black : Colors.grey,
//                   ),
//                   TextWidget(
//                     text: time,
//                     size: 11,
//                     color: Colors.grey,
//                   ),
//                 ],
//               ),
//               TextWidget(
//                 text: desc,
//                 size: 12,
//                 color: isCompleted ? Colors.black87 : Colors.grey,
//               ),
//               const Gap(20),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class RequestStatusScreen extends StatelessWidget {
  final Map<String, dynamic> event;

  const RequestStatusScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final String status =
        event["status"].toString().toLowerCase().trim(); // FIXED

    final int activeCount = _getActiveCount(status);
    final List<Map<String, dynamic>> timeline = _buildTimeline(status);

    return Scaffold(
      backgroundColor: kbackground,
      appBar: AppBar(title: const Text("Appointment Status")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ================= HEADER =================
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: kWhite,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        color: Colors.grey.shade200,
                      ),
                      const Gap(15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextWidget(
                            text: event["doctorName"],
                            size: 16,
                            weight: FontWeight.bold,
                          ),
                          TextWidget(
                            text:
                                "Chief of Surgery • Cardiovascular Specialist",
                            size: 12,
                            color: kBlacklightColor,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Gap(20),
                  Row(
                    children: [
                      Expanded(child: _infoBox("DATE", event["date"])),
                      const Gap(10),
                      Expanded(child: _infoBox("TIME", event["slotTime"])),
                    ],
                  ),
                ],
              ),
            ),

            const Gap(20),

            // ================= TIMELINE =================
            Column(
              children: List.generate(timeline.length, (index) {
                final item = timeline[index];

                return _timelineItem(
                  item["title"],
                  item["time"],
                  item["desc"],
                  index,
                  activeCount,
                  isLast: index == timeline.length - 1,
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  // ================= ACTIVE COUNT (FIXED RULES) =================
  int _getActiveCount(String status) {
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

  // ================= TIMELINE DATA =================
  List<Map<String, dynamic>> _buildTimeline(String status) {
    return [
      {
        "title": _firstTitle(status),
        "time": "Today, 09:45 AM",
        "desc": _firstDesc(status),
      },
      {
        "title": "Request Processed",
        "time": "Oct 20, 02:15 PM",
        "desc": "Doctor reviewed your request.",
      },
      {
        "title": _thirdTitle(status),
        "time": "Oct 19, 11:30 AM",
        "desc": _thirdDesc(status),
      },
      {
        "title": "Request Submitted",
        "time": "Oct 19, 10:00 AM",
        "desc": "Consultation request submitted.",
      },
    ];
  }

  // ================= FIRST STEP =================
  String _firstTitle(String status) {
    switch (status) {
      case "approved":
        return "Appointment Approved";
      case "missed":
        return "Appointment Missed";
      case "rescheduled":
        return "Appointment Rescheduled";
      default:
        return "Appointment Pending";
    }
  }

  String _firstDesc(String status) {
    switch (status) {
      case "approved":
        return "Your appointment has been confirmed.";
      case "missed":
        return "You missed your appointment slot.";
      case "rescheduled":
        return "Reschedule request submitted.";
      default:
        return "Your request is waiting for approval.";
    }
  }

  // ================= THIRD STEP (YOUR REQUIRED FIX) =================
  String _thirdTitle(String status) {
    if (status == "missed") return "Appointment Missed";
    if (status == "rescheduled") return "Appointment Rescheduled Requested";
    return "Initial Review";
  }

  String _thirdDesc(String status) {
    if (status == "missed") return "You missed your appointment slot.";
    if (status == "rescheduled") {
      return "Reschedule request has been submitted.";
    }
    return "System validated patient details.";
  }

  // ================= INFO BOX =================
  Widget _infoBox(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kbackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget(text: title, size: 10, color: kBlacklightColor),
          TextWidget(text: value, size: 14, weight: FontWeight.w600),
        ],
      ),
    );
  }

  // ================= TIMELINE ITEM (FIXED BLUE/GREY LOGIC) =================
  Widget _timelineItem(
    String title,
    String time,
    String desc,
    int index,
    int activeCount, {
    bool isLast = false,
  }) {
    final bool isCompleted = index < activeCount;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Icon(
              isCompleted ? Icons.circle : Icons.circle_outlined,
              color: isCompleted ? Colors.blue : Colors.grey.shade300,
              size: 24,
            ),

            if (!isLast)
              Container(
                width: 2,
                height: 60,
                color: isCompleted ? Colors.blue : Colors.grey.shade300,
              ),
          ],
        ),

        const Gap(15),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextWidget(
                    text: title,
                    size: 14,
                    weight: FontWeight.bold,
                    color: isCompleted ? Colors.black : Colors.grey,
                  ),
                  TextWidget(
                    text: time,
                    size: 11,
                    color: Colors.grey,
                  ),
                ],
              ),
              TextWidget(
                text: desc,
                size: 12,
                color: isCompleted ? Colors.black87 : Colors.grey,
              ),
              const Gap(20),
            ],
          ),
        ),
      ],
    );
  }
}