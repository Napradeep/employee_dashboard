class AppStrings {
  AppStrings._();

  // App
  static const String appName = 'Employee Dashboard';
  static const String appTagline = 'Your workspace, simplified';

  // Auth
  static const String login = 'Login';
  static const String logout = 'Logout';
  static const String email = 'Email Address';
  static const String password = 'Password';
  static const String emailHint = 'Enter your email';
  static const String passwordHint = 'Enter your password';
  static const String loginButton = 'Sign In';
  static const String welcomeBack = 'Welcome Back!';
  static const String loginSubtitle = 'Sign in to access your dashboard';

  // Validation
  static const String emailEmpty = 'Email cannot be empty';
  static const String emailInvalid = 'Please enter a valid email address';
  static const String passwordEmpty = 'Password cannot be empty';
  static const String passwordShort = 'Password must be at least 6 characters';

  // Dashboard
  static const String dashboard = 'Dashboard';
  static const String goodMorning = 'Good Morning';
  static const String goodAfternoon = 'Good Afternoon';
  static const String goodEvening = 'Good Evening';

  // Stats
  static const String attendance = 'Attendance';
  static const String leavesTaken = 'Leaves Taken';
  static const String pendingRequests = 'Pending Requests';
  static const String workingDays = 'Working Days';

  // Sections
  static const String attendanceDetails = 'Attendance Details';
  static const String leaveDetails = 'Leave Details';
  static const String upcomingHolidays = 'Upcoming Holidays';
  static const String quickActions = 'Quick Actions';

  // Status
  static const String approved = 'Approved';
  static const String pending = 'Pending';
  static const String rejected = 'Rejected';

  // Errors
  static const String genericError = 'Something went wrong. Please try again.';
  static const String networkError = 'No internet connection. Please check your network.';
  static const String sessionExpired = 'Your session has expired. Please login again.';
  static const String unauthorised = 'Invalid credentials. Please try again.';
  static const String noData = 'No data available';

  // Actions
  static const String retry = 'Retry';
  static const String cancel = 'Cancel';
  static const String confirm = 'Confirm';
  static const String applyLeave = 'Apply Leave';
  static const String viewAll = 'View All';
  static const String markAttendance = 'Mark Attendance';

  // Days
  static const List<String> weekDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
}
