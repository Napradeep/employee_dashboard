import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/dashboard_provider.dart';
import '../widgets/expandable_card.dart';
import '../widgets/greeting_header.dart';
import '../widgets/holiday_tile.dart';
import '../widgets/leave_tile.dart';
import '../widgets/shimmer_loading.dart';
import '../widgets/stat_card.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().loadDashboard();
    });
  }

  Future<void> _onRefresh() async {
    await context.read<DashboardProvider>().refresh();
  }

  Future<void> _onLogout() async {
    final confirmed = await _showLogoutDialog();
    if (confirmed == true && mounted) {
      await context.read<AuthProvider>().logout();
      if (mounted) context.go('/login');
    }
  }

  Future<bool?> _showLogoutDialog() {
    return showDialog<bool>(
      context: context,
      barrierColor: Colors.black54,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusXl)),
        title: const Text(AppStrings.logout,
            style: TextStyle(color: AppColors.textPrimary)),
        content: const Text('Are you sure you want to sign out?',
            style: TextStyle(color: AppColors.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text(AppStrings.cancel,
                style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text(AppStrings.logout),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(context, user?.name ?? 'Employee'),
      body: Consumer<DashboardProvider>(
        builder: (context, dashboard, _) {
          if (dashboard.status == DashboardStatus.loading) {
            return const DashboardShimmer();
          }
          if (dashboard.status == DashboardStatus.error) {
            return _ErrorState(
              message: dashboard.errorMessage ?? AppStrings.genericError,
              onRetry: _onRefresh,
            );
          }
          return _DashboardBody(
            dashboard: dashboard,
            user: user,
            onRefresh: _onRefresh,
          );
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, String name) {
    return AppBar(
      toolbarHeight: AppDimensions.appBarHeight,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            AppStrings.dashboard,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          Text(
            _todayDate(),
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textHint,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
              border: Border.all(color: AppColors.border, width: 0.5),
            ),
            child: const Icon(Icons.logout_rounded,
                color: AppColors.textSecondary, size: 20),
          ),
          onPressed: _onLogout,
          tooltip: 'Sign Out',
        ),
        const SizedBox(width: AppDimensions.sm),
      ],
    );
  }

  String _todayDate() {
    final now = DateTime.now();
    final months = [
      '', 'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    final days = ['', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return '${days[now.weekday]}, ${now.day} ${months[now.month]} ${now.year}';
  }
}

// ─── Dashboard Body ───────────────────────────────────────────────────────────
class _DashboardBody extends StatelessWidget {
  final DashboardProvider dashboard;
  final dynamic user;
  final Future<void> Function() onRefresh;

  const _DashboardBody({
    required this.dashboard,
    required this.user,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final stats = dashboard.stats;

    return RefreshIndicator(
      onRefresh: onRefresh,
      color: AppColors.primary,
      backgroundColor: AppColors.surfaceVariant,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          // ── Greeting ───────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: GreetingHeader(
              userName: user?.name ?? 'Employee',
              userRole: user?.role ?? 'Employee',
              avatarUrl: user?.avatarUrl,
            ),
          ),

          // ── Today Summary Strip ────────────────────────────────────────
          if (stats != null)
            SliverToBoxAdapter(
              child: _TodaySummaryBanner(stats: stats),
            ),

          const SliverToBoxAdapter(child: SizedBox(height: 4)),

          // ── Stat Cards ──────────────────────────────────────────────────
          if (stats != null)
            SliverToBoxAdapter(
              child: StatCardRow(
                cards: [
                  StatCardData(
                    title: AppStrings.attendance,
                    value: '${stats.attendancePercentage}%',
                    subtitle: '${stats.presentDays}/${stats.totalWorkingDays} days',
                    icon: Icons.event_available_rounded,
                  ),
                  StatCardData(
                    title: AppStrings.leavesTaken,
                    value: stats.leavesTaken.toString(),
                    subtitle: '${stats.leavesRemaining} remaining',
                    icon: Icons.beach_access_rounded,
                  ),
                  StatCardData(
                    title: AppStrings.pendingRequests,
                    value: stats.pendingRequests.toString(),
                    subtitle: 'awaiting approval',
                    icon: Icons.pending_actions_rounded,
                  ),
                  StatCardData(
                    title: AppStrings.workingDays,
                    value: stats.totalWorkingDays.toString(),
                    subtitle: '${stats.absentDays} absent',
                    icon: Icons.calendar_month_rounded,
                  ),
                ],
              ),
            ),

          const SliverToBoxAdapter(child: SizedBox(height: AppDimensions.sectionSpacing)),

          // ── Expandable Sections ─────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.screenPaddingH),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Attendance Details
                ExpandableCard(
                  title: AppStrings.attendanceDetails,
                  subtitle: 'Last 7 days',
                  headerIcon: Icons.fingerprint_rounded,
                  iconColor: AppColors.accent,
                  initiallyExpanded: true,
                  animationDelay: 100,
                  content: dashboard.attendance.isEmpty
                      ? const _EmptyContent(label: 'No attendance records')
                      : Column(
                          children: dashboard.attendance
                              .map((a) => AttendanceTile(attendance: a))
                              .toList(),
                        ),
                ),
                const SizedBox(height: AppDimensions.cardSpacing),

                // Leave Details
                ExpandableCard(
                  title: AppStrings.leaveDetails,
                  subtitle: '${dashboard.leaves.length} records this year',
                  headerIcon: Icons.beach_access_rounded,
                  iconColor: AppColors.warning,
                  animationDelay: 200,
                  content: dashboard.leaves.isEmpty
                      ? const _EmptyContent(label: 'No leave records')
                      : Column(
                          children: dashboard.leaves
                              .asMap()
                              .entries
                              .map((e) => LeaveTile(leave: e.value, index: e.key))
                              .toList(),
                        ),
                ),
                const SizedBox(height: AppDimensions.cardSpacing),

                // Upcoming Holidays
                ExpandableCard(
                  title: AppStrings.upcomingHolidays,
                  subtitle: '${dashboard.holidays.length} upcoming',
                  headerIcon: Icons.celebration_rounded,
                  iconColor: AppColors.error,
                  animationDelay: 300,
                  content: dashboard.holidays.isEmpty
                      ? const _EmptyContent(label: 'No upcoming holidays')
                      : Column(
                          children: dashboard.holidays
                              .asMap()
                              .entries
                              .map((e) => HolidayTile(holiday: e.value, index: e.key))
                              .toList(),
                        ),
                ),
                const SizedBox(height: AppDimensions.cardSpacing),

                // Quick Actions
                const _QuickActionsCard(),

                const SizedBox(height: AppDimensions.xxl),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Today Summary Banner ─────────────────────────────────────────────────────
class _TodaySummaryBanner extends StatelessWidget {
  final dynamic stats;
  const _TodaySummaryBanner({required this.stats});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.screenPaddingH,
        vertical: AppDimensions.sm,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.md, vertical: AppDimensions.md),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.primary.withValues(alpha: 0.15),
              AppColors.accent.withValues(alpha: 0.08),
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.2), width: 0.5),
        ),
        child: Row(
          children: [
            const Icon(Icons.wb_sunny_rounded,
                color: AppColors.warning, size: 20),
            const SizedBox(width: AppDimensions.sm),
            Expanded(
              child: Text(
                'Your attendance rate is ${stats.attendancePercentage}% this month. Keep it up! 🎯',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Quick Actions Card ───────────────────────────────────────────────────────
class _QuickActionsCard extends StatelessWidget {
  const _QuickActionsCard();

  static const List<_QuickAction> _actions = [
    _QuickAction(
        icon: Icons.add_circle_outline_rounded,
        label: 'Apply Leave',
        color: AppColors.primary),
    _QuickAction(
        icon: Icons.qr_code_scanner_rounded,
        label: 'Mark\nAttendance',
        color: AppColors.accent),
    _QuickAction(
        icon: Icons.assignment_outlined,
        label: 'Requests',
        color: AppColors.warning),
    _QuickAction(
        icon: Icons.account_circle_outlined,
        label: 'My Profile',
        color: AppColors.info),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.md),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.xs,
              vertical: AppDimensions.xs,
            ),
            child: Text(
              AppStrings.quickActions,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: _actions.map((a) => _QuickActionButton(action: a)).toList(),
          ),
        ],
      ),
    );
  }
}

class _QuickAction {
  final IconData icon;
  final String label;
  final Color color;
  const _QuickAction({required this.icon, required this.label, required this.color});
}

class _QuickActionButton extends StatelessWidget {
  final _QuickAction action;
  const _QuickActionButton({required this.action});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: action.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
              border: Border.all(
                  color: action.color.withValues(alpha: 0.25), width: 0.5),
            ),
            child: Icon(action.icon, color: action.color, size: AppDimensions.iconMd),
          ),
          const SizedBox(height: AppDimensions.xs),
          Text(
            action.label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 10,
              fontWeight: FontWeight.w500,
              height: 1.3,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ─── Error State ──────────────────────────────────────────────────────────────
class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(AppDimensions.lg),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.wifi_off_rounded,
                color: AppColors.error,
                size: AppDimensions.iconXl,
              ),
            ),
            const SizedBox(height: AppDimensions.lg),
            Text(
              'Oops! Something went wrong',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.sm),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.lg),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text(AppStrings.retry),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Empty Content ────────────────────────────────────────────────────────────
class _EmptyContent extends StatelessWidget {
  final String label;
  const _EmptyContent({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.inbox_rounded,
              color: AppColors.textHint, size: AppDimensions.iconMd),
          const SizedBox(width: AppDimensions.sm),
          Text(label,
              style: const TextStyle(
                  color: AppColors.textHint, fontSize: 13)),
        ],
      ),
    );
  }
}
