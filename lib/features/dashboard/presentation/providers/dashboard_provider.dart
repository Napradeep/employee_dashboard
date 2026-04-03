import 'package:flutter/material.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/attendance_entity.dart';
import '../../domain/entities/holiday_entity.dart';
import '../../domain/entities/leave_entity.dart';
import '../../domain/entities/stats_entity.dart';
import '../../domain/usecases/get_dashboard_data_usecase.dart';

enum DashboardStatus { initial, loading, loaded, error }

class DashboardProvider extends ChangeNotifier {
  final GetDashboardStatsUseCase _getStatsUseCase;
  final GetLeavesUseCase _getLeavesUseCase;
  final GetHolidaysUseCase _getHolidaysUseCase;
  final GetAttendanceDetailsUseCase _getAttendanceUseCase;

  DashboardStatus _status = DashboardStatus.initial;
  StatsEntity? _stats;
  List<LeaveEntity> _leaves = [];
  List<HolidayEntity> _holidays = [];
  List<AttendanceEntity> _attendance = [];
  String? _errorMessage;

  DashboardProvider({
    required GetDashboardStatsUseCase getStatsUseCase,
    required GetLeavesUseCase getLeavesUseCase,
    required GetHolidaysUseCase getHolidaysUseCase,
    required GetAttendanceDetailsUseCase getAttendanceUseCase,
  })  : _getStatsUseCase = getStatsUseCase,
        _getLeavesUseCase = getLeavesUseCase,
        _getHolidaysUseCase = getHolidaysUseCase,
        _getAttendanceUseCase = getAttendanceUseCase;

  // ── Getters ────────────────────────────────────────────────────────────────
  DashboardStatus get status => _status;
  StatsEntity? get stats => _stats;
  List<LeaveEntity> get leaves => _leaves;
  List<HolidayEntity> get holidays => _holidays;
  List<AttendanceEntity> get attendance => _attendance;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == DashboardStatus.loading;
  bool get hasData => _status == DashboardStatus.loaded;

  // ── Load All Dashboard Data ────────────────────────────────────────────────
  Future<void> loadDashboard() async {
    _status = DashboardStatus.loading;
    _errorMessage = null;
    notifyListeners();

    // Load all in parallel
    final results = await Future.wait([
      _getStatsUseCase(),
      _getLeavesUseCase(),
      _getHolidaysUseCase(),
      _getAttendanceUseCase(),
    ]);

    final statsResult = results[0] as dynamic;
    final leavesResult = results[1] as dynamic;
    final holidaysResult = results[2] as dynamic;
    final attendanceResult = results[3] as dynamic;

    bool hasError = false;

    statsResult.fold(
      (Failure f) {
        _errorMessage = f.message;
        hasError = true;
      },
      (StatsEntity s) => _stats = s,
    );

    leavesResult.fold(
      (Failure f) => hasError = true,
      (List<LeaveEntity> l) => _leaves = l,
    );

    holidaysResult.fold(
      (Failure f) => hasError = true,
      (List<HolidayEntity> h) => _holidays = h,
    );

    attendanceResult.fold(
      (Failure f) => hasError = true,
      (List<AttendanceEntity> a) => _attendance = a,
    );

    _status = hasError && _stats == null
        ? DashboardStatus.error
        : DashboardStatus.loaded;
    notifyListeners();
  }

  Future<void> refresh() => loadDashboard();

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
