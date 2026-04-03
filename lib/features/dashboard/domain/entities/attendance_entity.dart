import 'package:equatable/equatable.dart';

class AttendanceEntity extends Equatable {
  final String id;
  final DateTime date;
  final String? checkIn;
  final String? checkOut;
  final String status; // Present, Absent, Half Day, WFH
  final double? hoursWorked;

  const AttendanceEntity({
    required this.id,
    required this.date,
    this.checkIn,
    this.checkOut,
    required this.status,
    this.hoursWorked,
  });

  @override
  List<Object?> get props =>
      [id, date, checkIn, checkOut, status, hoursWorked];
}
