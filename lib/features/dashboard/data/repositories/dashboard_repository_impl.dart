import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/attendance_entity.dart';
import '../../domain/entities/holiday_entity.dart';
import '../../domain/entities/leave_entity.dart';
import '../../domain/entities/stats_entity.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/dashboard_remote_datasource.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardRemoteDataSource _remoteDataSource;

  DashboardRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, StatsEntity>> getDashboardStats() async {
    try {
      final stats = await _remoteDataSource.getDashboardStats();
      return Right(stats);
    } on Failure catch (f) {
      return Left(f);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<LeaveEntity>>> getLeaves() async {
    try {
      final leaves = await _remoteDataSource.getLeaves();
      return Right(leaves);
    } on Failure catch (f) {
      return Left(f);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<HolidayEntity>>> getHolidays() async {
    try {
      final holidays = await _remoteDataSource.getHolidays();
      return Right(holidays);
    } on Failure catch (f) {
      return Left(f);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<AttendanceEntity>>> getAttendanceDetails() async {
    try {
      final attendance = await _remoteDataSource.getAttendanceDetails();
      return Right(attendance);
    } on Failure catch (f) {
      return Left(f);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }
}
