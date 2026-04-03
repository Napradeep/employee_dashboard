import '../../domain/entities/attendance_entity.dart';

class AttendanceModel extends AttendanceEntity {
  const AttendanceModel({
    required super.id,
    required super.date,
    super.checkIn,
    super.checkOut,
    required super.status,
    super.hoursWorked,
  });

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return AttendanceModel(
      id: json['id']?.toString() ?? '',
      date: DateTime.parse(json['date'] as String),
      checkIn: json['check_in'] as String?,
      checkOut: json['check_out'] as String?,
      status: json['status'] as String? ?? 'Present',
      hoursWorked: (json['hours_worked'] as num?)?.toDouble(),
    );
  }

  static List<AttendanceModel> mockList() {
    final now = DateTime.now();
    return List.generate(7, (i) {
      final date = now.subtract(Duration(days: i));
      final isWeekend = date.weekday == 6 || date.weekday == 7;
      final statuses = isWeekend ? 'Weekend' : (i == 3 ? 'Absent' : 'Present');
      return AttendanceModel(
        id: 'att_$i',
        date: date,
        checkIn: isWeekend || i == 3 ? null : '09:${(10 + i).toString().padLeft(2, '0')} AM',
        checkOut: isWeekend || i == 3 ? null : '06:${(i * 5).toString().padLeft(2, '0')} PM',
        status: statuses,
        hoursWorked: isWeekend || i == 3 ? null : (8.0 + (i % 2) * 0.5),
      );
    });
  }
}
