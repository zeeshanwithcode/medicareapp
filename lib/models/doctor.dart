class Doctor {
  final String id;
  final String name;
  final String specialty;
  final String hospital;
  final double rating;
  final int reviews;
  final int experience;
  final double fee;
  final String avatar;
  final bool isAvailable;
  final List<String> availableDays;

  const Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.hospital,
    required this.rating,
    required this.reviews,
    required this.experience,
    required this.fee,
    required this.avatar,
    this.isAvailable = true,
    this.availableDays = const [
      'Mon',
      'Tue',
      'Wed',
      'Thu',
      'Fri',
    ],
  });

  /// Mock doctors for demo
  static List<Doctor> mockDoctors = const [
    Doctor(
      id: '1',
      name: 'Dr. Sarah Johnson',
      specialty: 'Cardiologist',
      hospital: 'Apollo Hospital',
      rating: 4.9,
      reviews: 234,
      experience: 12,
      fee: 500,
      avatar: 'SJ',
    ),
    Doctor(
      id: '2',
      name: 'Dr. Michael Chen',
      specialty: 'Neurologist',
      hospital: 'Max Healthcare',
      rating: 4.8,
      reviews: 189,
      experience: 10,
      fee: 600,
      avatar: 'MC',
    ),
    Doctor(
      id: '3',
      name: 'Dr. Priya Sharma',
      specialty: 'Dermatologist',
      hospital: 'Fortis Hospital',
      rating: 4.7,
      reviews: 312,
      experience: 8,
      fee: 400,
      avatar: 'PS',
    ),
    Doctor(
      id: '4',
      name: 'Dr. James Wilson',
      specialty: 'Orthopedic',
      hospital: 'AIIMS Delhi',
      rating: 4.9,
      reviews: 421,
      experience: 15,
      fee: 700,
      avatar: 'JW',
    ),
    Doctor(
      id: '5',
      name: 'Dr. Aisha Patel',
      specialty: 'Pediatrician',
      hospital: 'Medanta Hospital',
      rating: 4.6,
      reviews: 156,
      experience: 6,
      fee: 350,
      avatar: 'AP',
    ),
    Doctor(
      id: '6',
      name: 'Dr. Robert Lee',
      specialty: 'General Physician',
      hospital: 'City Care Clinic',
      rating: 4.5,
      reviews: 98,
      experience: 5,
      fee: 300,
      avatar: 'RL',
    ),
  ];
}
