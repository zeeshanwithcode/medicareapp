import 'doctor.dart';

class Appointment {
  final String id;
  final Doctor doctor;
  final DateTime dateTime;
  final String status; // upcoming, completed, cancelled
  final String type; // in-person, video

  const Appointment({
    required this.id,
    required this.doctor,
    required this.dateTime,
    required this.status,
    required this.type,
  });

  static List<Appointment> mockAppointments = [
    Appointment(
      id: '1',
      doctor: Doctor.mockDoctors[0],
      dateTime: DateTime.now().add(const Duration(days: 2, hours: 3)),
      status: 'upcoming',
      type: 'in-person',
    ),
    Appointment(
      id: '2',
      doctor: Doctor.mockDoctors[2],
      dateTime: DateTime.now().add(const Duration(days: 5, hours: 1)),
      status: 'upcoming',
      type: 'video',
    ),
    Appointment(
      id: '3',
      doctor: Doctor.mockDoctors[1],
      dateTime: DateTime.now().subtract(const Duration(days: 3)),
      status: 'completed',
      type: 'in-person',
    ),
    Appointment(
      id: '4',
      doctor: Doctor.mockDoctors[4],
      dateTime: DateTime.now().subtract(const Duration(days: 10)),
      status: 'completed',
      type: 'video',
    ),
  ];
}
