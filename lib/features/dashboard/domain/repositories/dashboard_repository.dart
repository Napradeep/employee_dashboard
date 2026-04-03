import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/attendance_entity.dart';
import '../entities/holiday_entity.dart';
import '../entities/leave_entity.dart';
import '../entities/stats_entity.dart';

abstract class DashboardRepository {
  Future<Either<Failure, StatsEntity>> getDashboardStats();
  Future<Either<Failure, List<LeaveEntity>>> getLeaves();
  Future<Either<Failure, List<HolidayEntity>>> getHolidays();
  Future<Either<Failure, List<AttendanceEntity>>> getAttendanceDetails();
}
