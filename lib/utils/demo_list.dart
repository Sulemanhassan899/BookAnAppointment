// ─────────────────────────────────────────────
// APPOINTMENT STATS (UI DATA ONLY)
// ─────────────────────────────────────────────
import 'package:appointment_booking/models/patient_appointment.dart';
import 'package:appointment_booking/models/patient_history_model.dart';
import 'package:appointment_booking/models/status_card_model.dart';
import 'package:flutter/material.dart';

final List<DashboardStatModel> appointmentStats = const [
  DashboardStatModel(
    title: 'Today',
    count: 1,
    subtitle: 'appointments',
    icon: Icons.calendar_today_rounded,
    color: Color(0xFF3B5BDB),
  ),
  DashboardStatModel(
    title: 'This Week',
    count: 1,
    subtitle: 'appointments',
    icon: Icons.calendar_view_week_rounded,
    color: Color(0xFF7950F2),
  ),
  DashboardStatModel(
    title: 'This Month',
    count: 1,
    subtitle: 'appointments',
    icon: Icons.calendar_month_rounded,
    color: Color(0xFF2ECC71),
  ),
  DashboardStatModel(
    title: 'Upcoming/Pending',
    count: 0,
    subtitle: 'need action',
    icon: Icons.hourglass_bottom_rounded,
    color: Color.fromARGB(255, 233, 30, 30),
  ),
];

// ─────────────────────────────────────────────
// COLLECTION STATS
// ─────────────────────────────────────────────
final List<DashboardStatModel> collectionStats = const [
  DashboardStatModel(
    title: "Today",
    amount: 2300.00,
    icon: Icons.wb_sunny_outlined,
    color: Color(0xFF2ECC71),
  ),
  DashboardStatModel(
    title: 'This Week',
    amount: 2300.00,
    icon: Icons.date_range_outlined,
    color: Color(0xFF5B7FDE),
    trailingText: 'Jun 15 – Jun 21, 2026',
  ),
  DashboardStatModel(
    title: 'This Month',
    amount: 2300.00,
    icon: Icons.savings_outlined,
    color: Color(0xFFE91E8C),
  ),
  DashboardStatModel(
    title: "Pending",
    amount: 2300.00,
    icon: Icons.pending,
    color: Color.fromARGB(255, 233, 30, 30),
  ),
];

// ─────────────────────────────────────────────
// Patient Appointment STATS
// ─────────────────────────────────────────────

final List<PatientAppointment> allAppointments = [
  // TODAY
  PatientAppointment(
    time: "09:00 - 09:30",
    clinicLocation: "My Home",
    patientName: "Ahmed Ali",
    contact: "03000000001",
    note: "Routine checkup",
    status: "Today",
    bill: "Paid",
  ),
  PatientAppointment(
    time: "11:00 - 11:30",
    clinicLocation: "PAF Hospital",
    patientName: "Sara Khan",
    contact: "03000000002",
    note: "Follow-up",
    status: "Today",
    bill: "Unpaid",
  ),

  // THIS WEEK
  PatientAppointment(
    time: "14:00 - 14:30",
    clinicLocation: "My Home",
    patientName: "Usman Tariq",
    contact: "03000000003",
    note: "Consultation",
    status: "This Week",
    bill: "Paid",
  ),

  // THIS MONTH
  PatientAppointment(
    time: "16:00 - 16:30",
    clinicLocation: "PAF Hospital",
    patientName: "Hassan Raza",
    contact: "03000000004",
    note: "Dental",
    status: "This Month",
    bill: "Unpaid",
  ),

  // UPCOMING
  PatientAppointment(
    time: "18:00 - 18:30",
    clinicLocation: "My Home",
    patientName: "Ali Raza",
    contact: "03001234567",
    note: "First visit",
    status: "Upcoming",
    bill: "Unpaid",
  ),
];

// ─────────────────────────────────────────────
// Patient Hisotry STATS
// ─────────────────────────────────────────────

final List<PatientHistory> allPatientHistory = [
  PatientHistory(
    name: "Yafrah Naveed",
    phone: "03333337928",
    email: "yafrah@example.com",
    visits: [
      PatientVisit(
        date: "2026-06-17",
        time: "21:30 - 22:00",
        clinicLocation: "My Home",
        status: "Accepted",
        patientVisited: "Yes",
        paymentReceived: "Yes",
        paymentMethod: "HBL Bank",
        payable: 3000,
        discount: 700,
        netPayable: 2300,
        bankDetail: "PK08HABB0001557000426803",
        note: "Routine checkup",
      ),
      PatientVisit(
        date: "2026-05-10",
        time: "10:00 - 10:30",
        clinicLocation: "PAF Hospital",
        status: "Accepted",
        patientVisited: "Yes",
        paymentReceived: "Yes",
        paymentMethod: "Cash",
        payable: 2000,
        discount: 0,
        netPayable: 2000,
        bankDetail: "",
        note: "Follow-up",
      ),
    ],
  ),
  PatientHistory(
    name: "Ali Raza",
    phone: "03001234567",
    email: "ali.raza@example.com",
    visits: [
      PatientVisit(
        date: "2026-06-15",
        time: "09:00 - 09:30",
        clinicLocation: "PAF Hospital",
        status: "Pending",
        patientVisited: "No",
        paymentReceived: "No",
        paymentMethod: "JazzCash",
        payable: 1500,
        discount: 200,
        netPayable: 1300,
        bankDetail: "0300-0000000",
        note: "First visit",
      ),
    ],
  ),
  PatientHistory(
    name: "Iqbal Hassan",
    phone: "03211112222",
    email: "iqbal.h@example.com",
    visits: [
      PatientVisit(
        date: "2026-06-10",
        time: "14:00 - 14:30",
        clinicLocation: "My Home",
        status: "Accepted",
        patientVisited: "Yes",
        paymentReceived: "Yes",
        paymentMethod: "EasyPaisa",
        payable: 2500,
        discount: 500,
        netPayable: 2000,
        bankDetail: "0311-0000000",
        note: "Blood pressure check",
      ),
    ],
  ),
  PatientHistory(
    name: "Iqbal Mirza",
    phone: "03459998877",
    email: "iqbal.mirza@example.com",
    visits: [
      PatientVisit(
        date: "2026-06-08",
        time: "11:00 - 11:30",
        clinicLocation: "PAF Hospital",
        status: "Rejected",
        patientVisited: "No",
        paymentReceived: "No",
        paymentMethod: "Cash",
        payable: 1000,
        discount: 0,
        netPayable: 1000,
        bankDetail: "",
        note: "Did not show up",
      ),
    ],
  ),
];
