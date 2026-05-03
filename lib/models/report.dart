class HealthReport {
  final String id;
  final String title;
  final String type; // blood_test, xray, mri, prescription, ecg
  final DateTime date;
  final String doctorName;
  final String status; // normal, attention, critical

  const HealthReport({
    required this.id,
    required this.title,
    required this.type,
    required this.date,
    required this.doctorName,
    required this.status,
  });

  static List<HealthReport> mockReports = [
    HealthReport(
      id: '1',
      title: 'Complete Blood Count',
      type: 'blood_test',
      date: DateTime.now().subtract(const Duration(days: 5)),
      doctorName: 'Dr. Sarah Johnson',
      status: 'normal',
    ),
    HealthReport(
      id: '2',
      title: 'Chest X-Ray',
      type: 'xray',
      date: DateTime.now().subtract(const Duration(days: 15)),
      doctorName: 'Dr. Michael Chen',
      status: 'normal',
    ),
    HealthReport(
      id: '3',
      title: 'ECG Report',
      type: 'ecg',
      date: DateTime.now().subtract(const Duration(days: 30)),
      doctorName: 'Dr. Sarah Johnson',
      status: 'attention',
    ),
    HealthReport(
      id: '4',
      title: 'Lipid Profile',
      type: 'blood_test',
      date: DateTime.now().subtract(const Duration(days: 45)),
      doctorName: 'Dr. Priya Sharma',
      status: 'normal',
    ),
    HealthReport(
      id: '5',
      title: 'Brain MRI Scan',
      type: 'mri',
      date: DateTime.now().subtract(const Duration(days: 60)),
      doctorName: 'Dr. Michael Chen',
      status: 'normal',
    ),
    HealthReport(
      id: '6',
      title: 'Prescription — Migraine',
      type: 'prescription',
      date: DateTime.now().subtract(const Duration(days: 3)),
      doctorName: 'Dr. Michael Chen',
      status: 'normal',
    ),
  ];
}
