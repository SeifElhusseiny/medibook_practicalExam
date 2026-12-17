class Booking {
  final int? id;
  final String patientName;
  final String doctorName;
  final DateTime dateTime;

  const Booking({
    this.id,
    required this.patientName,
    required this.doctorName,
    required this.dateTime,
  });

  // Change these keys if your section 5 uses different column names.
  Map<String, Object?> toMap() => {
    'id': id,
    'patient_name': patientName,
    'doctor_name': doctorName,
    'date_time': dateTime.toIso8601String(),
  };

  factory Booking.fromMap(Map<String, Object?> map) => Booking(
    id: map['id'] as int,
    patientName: map['patient_name'] as String,
    doctorName: map['doctor_name'] as String,
    dateTime: DateTime.parse(map['date_time'] as String),
  );
}
