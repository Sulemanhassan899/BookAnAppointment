class PatientAppointment {
  final String time;
  final String clinicLocation;
  final String patientName;
  final String contact;
  final String note;
  final String status; // Accepted / Missed / Completed / Upcoming
  final String bill;

  PatientAppointment({
    required this.time,
    required this.clinicLocation,
    required this.patientName,
    required this.contact,
    required this.note,
    required this.status,
    required this.bill,
  });
}