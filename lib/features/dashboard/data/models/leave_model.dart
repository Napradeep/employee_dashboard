import '../../domain/entities/leave_entity.dart';

class LeaveModel extends LeaveEntity {
  const LeaveModel({
    required super.id,
    required super.type,
    required super.fromDate,
    required super.toDate,
    required super.days,
    required super.status,
    required super.reason,
    super.approvedBy,
  });

  factory LeaveModel.fromJson(Map<String, dynamic> json) {
    return LeaveModel(
      id: json['id']?.toString() ?? '',
      type: json['type'] as String? ?? 'Casual Leave',
      fromDate: DateTime.parse(json['from_date'] as String),
      toDate: DateTime.parse(json['to_date'] as String),
      days: json['days'] as int? ?? 1,
      status: _parseStatus(json['status'] as String?),
      reason: json['reason'] as String? ?? '',
      approvedBy: json['approved_by'] as String?,
    );
  }

  static LeaveStatus _parseStatus(String? status) {
    switch (status?.toLowerCase()) {
      case 'approved':
        return LeaveStatus.approved;
      case 'rejected':
        return LeaveStatus.rejected;
      default:
        return LeaveStatus.pending;
    }
  }

  static List<LeaveModel> mockList() {
    return [
      LeaveModel(
        id: 'leave_001',
        type: 'Casual Leave',
        fromDate: DateTime(2026, 3, 10),
        toDate: DateTime(2026, 3, 11),
        days: 2,
        status: LeaveStatus.approved,
        reason: 'Family function',
        approvedBy: 'Rajesh Kumar',
      ),
      LeaveModel(
        id: 'leave_002',
        type: 'Sick Leave',
        fromDate: DateTime(2026, 2, 20),
        toDate: DateTime(2026, 2, 20),
        days: 1,
        status: LeaveStatus.approved,
        reason: 'Not feeling well',
        approvedBy: 'Rajesh Kumar',
      ),
      LeaveModel(
        id: 'leave_003',
        type: 'Work From Home',
        fromDate: DateTime(2026, 4, 5),
        toDate: DateTime(2026, 4, 5),
        days: 1,
        status: LeaveStatus.pending,
        reason: 'Internet maintenance at office',
      ),
      LeaveModel(
        id: 'leave_004',
        type: 'Earned Leave',
        fromDate: DateTime(2026, 4, 14),
        toDate: DateTime(2026, 4, 16),
        days: 3,
        status: LeaveStatus.pending,
        reason: 'Vacation',
      ),
      LeaveModel(
        id: 'leave_005',
        type: 'Casual Leave',
        fromDate: DateTime(2026, 1, 15),
        toDate: DateTime(2026, 1, 15),
        days: 1,
        status: LeaveStatus.rejected,
        reason: 'Personal work',
      ),
    ];
  }
}
