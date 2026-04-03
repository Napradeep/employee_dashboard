import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/attendance_entity.dart';
import '../entities/holiday_entity.dart';
import '../entities/leave_entity.dart';
import '../entities/stats_entity.dart';
import '../repositories/dashboard_repository.dart';

class GetDashboardStatsUseCase {
  final DashboardRepository _repository;
  const GetDashboardStatsUseCase(this._repository);

  Future<Either<Failure, StatsEntity>> call() =>
      _repository.getDashboardStats();
}

class GetLeavesUseCase {
  final DashboardRepository _repository;
  const GetLeavesUseCase(this._repository);

  Future<Either<Failure, List<LeaveEntity>>> call() =>
      _repository.getLeaves();
}

class GetHolidaysUseCase {
  final DashboardRepository _repository;
  const GetHolidaysUseCase(this._repository);

  Future<Either<Failure, List<HolidayEntity>>> call() =>
      _repository.getHolidays();
}

class GetAttendanceDetailsUseCase {
  final DashboardRepository _repository;
  const GetAttendanceDetailsUseCase(this._repository);

  Future<Either<Failure, List<AttendanceEntity>>> call() =>
      _repository.getAttendanceDetails();
}
