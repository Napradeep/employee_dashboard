import 'package:equatable/equatable.dart';

enum LeaveStatus { approved, pending, rejected }

class LeaveEntity extends Equatable {
  final String id;
  final String type;
  final DateTime fromDate;
  final DateTime toDate;
  final int days;
  final LeaveStatus status;
  final String reason;
  final String? approvedBy;

  const LeaveEntity({
    required this.id,
    required this.type,
    required this.fromDate,
    required this.toDate,
    required this.days,
    required this.status,
    required this.reason,
    this.approvedBy,
  });

  @override
  List<Object?> get props =>
      [id, type, fromDate, toDate, days, status, reason, approvedBy];
}
