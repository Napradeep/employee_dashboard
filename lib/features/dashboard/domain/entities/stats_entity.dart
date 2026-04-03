import 'package:equatable/equatable.dart';

class StatsEntity extends Equatable {
  final int attendancePercentage;
  final int leavesTaken;
  final int leavesRemaining;
  final int pendingRequests;
  final int totalWorkingDays;
  final int presentDays;
  final int absentDays;

  const StatsEntity({
    required this.attendancePercentage,
    required this.leavesTaken,
    required this.leavesRemaining,
    required this.pendingRequests,
    required this.totalWorkingDays,
    required this.presentDays,
    required this.absentDays,
  });

  @override
  List<Object?> get props => [
        attendancePercentage,
        leavesTaken,
        leavesRemaining,
        pendingRequests,
        totalWorkingDays,
        presentDays,
        absentDays,
      ];
}
