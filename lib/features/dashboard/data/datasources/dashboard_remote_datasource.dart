import '../models/attendance_model.dart';
import '../models/holiday_model.dart';
import '../models/leave_model.dart';
import '../models/stats_model.dart';

abstract class DashboardRemoteDataSource {
  Future<StatsModel> getDashboardStats();
  Future<List<LeaveModel>> getLeaves();
  Future<List<HolidayModel>> getHolidays();
  Future<List<AttendanceModel>> getAttendanceDetails();
}

/// Mock implementation — replace internals with real Dio calls when API is ready.
class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  // final DioClient _client;
  // DashboardRemoteDataSourceImpl(this._client);

  @override
  Future<StatsModel> getDashboardStats() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return StatsModel.mock();
  }

  @override
  Future<List<LeaveModel>> getLeaves() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return LeaveModel.mockList();
  }

  @override
  Future<List<HolidayModel>> getHolidays() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return HolidayModel.mockList();
  }

  @override
  Future<List<AttendanceModel>> getAttendanceDetails() async {
    await Future.delayed(const Duration(milliseconds: 700));
    return AttendanceModel.mockList();
  }
}
