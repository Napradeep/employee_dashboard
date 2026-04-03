import '../../domain/entities/stats_entity.dart';

class StatsModel extends StatsEntity {
  const StatsModel({
    required super.attendancePercentage,
    required super.leavesTaken,
    required super.leavesRemaining,
    required super.pendingRequests,
    required super.totalWorkingDays,
    required super.presentDays,
    required super.absentDays,
  });

  factory StatsModel.fromJson(Map<String, dynamic> json) {
    return StatsModel(
      attendancePercentage: json['attendance_percentage'] as int? ?? 0,
      leavesTaken: json['leaves_taken'] as int? ?? 0,
      leavesRemaining: json['leaves_remaining'] as int? ?? 0,
      pendingRequests: json['pending_requests'] as int? ?? 0,
      totalWorkingDays: json['total_working_days'] as int? ?? 0,
      presentDays: json['present_days'] as int? ?? 0,
      absentDays: json['absent_days'] as int? ?? 0,
    );
  }

  factory StatsModel.mock() {
    return const StatsModel(
      attendancePercentage: 92,
      leavesTaken: 5,
      leavesRemaining: 7,
      pendingRequests: 2,
      totalWorkingDays: 22,
      presentDays: 20,
      absentDays: 2,
    );
  }
}
