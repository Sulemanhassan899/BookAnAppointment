// lib/models/patient_history_model.dart

class PatientVisit {
  final String date;
  final String time;
  final String clinicLocation;
  final String status;
  final String patientVisited;
  final String paymentReceived;
  final String paymentMethod;
  final double payable;
  final double discount;
  final double netPayable;
  final String bankDetail;
  final String note;

  const PatientVisit({
    required this.date,
    required this.time,
    required this.clinicLocation,
    required this.status,
    required this.patientVisited,
    required this.paymentReceived,
    required this.paymentMethod,
    required this.payable,
    required this.discount,
    required this.netPayable,
    required this.bankDetail,
    required this.note,
  });

  double get netAmount => payable - discount;
}

class PatientHistory {
  final String name;
  final String phone;
  final String email;
  final List<PatientVisit> visits;

  const PatientHistory({
    required this.name,
    required this.phone,
    required this.email,
    required this.visits,
  });

  // ── Derived helpers used by both list and detail screens ─────────────────
  int get totalVisits => visits.length;

  /// Unique clinics this patient has visited
  List<String> get clinicsVisited =>
      visits.map((v) => v.clinicLocation).toSet().toList();

  /// Last visit date (most recent)
  String get lastVisitDate =>
      visits.isNotEmpty ? visits.first.date : "—";

  /// Total amount paid (paymentReceived == "Yes")
  double get totalPaid => visits
      .where((v) => v.paymentReceived == "Yes")
      .fold(0.0, (sum, v) => sum + v.netPayable);
}