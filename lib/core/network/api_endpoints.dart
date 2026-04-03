class ApiEndpoints {
  ApiEndpoints._();

  // Base URL — replace with real API base URL
  static const String baseUrl = 'https://mocki.io/v1';

  // Auth
  static const String login = '/login';
  static const String logout = '/logout';
  static const String refreshToken = '/refresh-token';

  // Dashboard
  static const String dashboardStats = '/dashboard/stats';
  static const String attendanceDetails = '/attendance/details';
  static const String leaveDetails = '/leaves';
  static const String holidays = '/holidays';
  static const String userProfile = '/user/profile';

  // Timeouts
  static const int connectTimeout = 30000; // 30s
  static const int receiveTimeout = 30000;
  static const int sendTimeout = 30000;
}
