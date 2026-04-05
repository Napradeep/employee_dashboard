import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_states.dart';
import '../providers/dashboard_provider.dart';
import 'expandable_card.dart';
import 'greeting_header.dart';
import 'holiday_tile.dart';
import 'leave_tile.dart';
import 'quick_actions.dart';
import 'stat_card.dart';
import 'today_summary.dart';

class DashboardBody extends StatelessWidget {
  final DashboardProvider dashboard;
  final dynamic user;
  final Future<void> Function() onRefresh;

  const DashboardBody({
    super.key,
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
      backgroundColor: AppColors.cardBackground,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverToBoxAdapter(
            child: GreetingHeader(
              userName: user?.name ?? 'Employee',
              userRole: user?.role ?? 'Employee',
              avatarUrl: user?.avatarUrl,
            ),
          ),
          if (stats != null)
            SliverToBoxAdapter(
              child: TodaySummaryBanner(stats: stats),
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 4)),
          if (stats != null)
            SliverToBoxAdapter(
              child: StatCardRow(
                cards: [
                  StatCardData(
                    title: AppStrings.attendance,
                    value: '${stats.attendancePercentage}%',
                    subtitle:
                        '${stats.presentDays}/${stats.totalWorkingDays} days',
                    icon: Icons.event_available_rounded,
                  ),
                  StatCardData(
                    title: AppStrings.leavesTaken,
                    value: stats.leavesTaken.toString(),
                    subtitle: '${stats.leavesRemaining} remaining',
                    icon: Icons.work_history,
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
          const SliverToBoxAdapter(
              child: SizedBox(height: AppDimensions.sectionSpacing)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.screenPaddingH),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                ExpandableCard(
                  title: AppStrings.attendanceDetails,
                  subtitle: 'Last 7 days',
                  headerIcon: Icons.fingerprint_rounded,
                  iconColor: AppColors.accent,
                  initiallyExpanded: true,
                  animationDelay: 100,
                  content: dashboard.attendance.isEmpty
                      ? const AppEmptyContent(label: 'No attendance records')
                      : Column(
                          children: dashboard.attendance
                              .map((a) => AttendanceTile(attendance: a))
                              .toList(),
                        ),
                ),
                const SizedBox(height: AppDimensions.cardSpacing),
                ExpandableCard(
                  title: AppStrings.leaveDetails,
                  subtitle: '${dashboard.leaves.length} records this year',
                  headerIcon: Icons.work_history,
                  iconColor: AppColors.warning,
                  animationDelay: 200,
                  content: dashboard.leaves.isEmpty
                      ? const AppEmptyContent(label: 'No leave records')
                      : Column(
                          children: dashboard.leaves
                              .asMap()
                              .entries
                              .map((e) =>
                                  LeaveTile(leave: e.value, index: e.key))
                              .toList(),
                        ),
                ),
                const SizedBox(height: AppDimensions.cardSpacing),
                ExpandableCard(
                  title: AppStrings.upcomingHolidays,
                  subtitle: '${dashboard.holidays.length} upcoming',
                  headerIcon: Icons.celebration_rounded,
                  iconColor: AppColors.error,
                  animationDelay: 300,
                  content: dashboard.holidays.isEmpty
                      ? const AppEmptyContent(label: 'No upcoming holidays')
                      : Column(
                          children: dashboard.holidays
                              .asMap()
                              .entries
                              .map((e) =>
                                  HolidayTile(holiday: e.value, index: e.key))
                              .toList(),
                        ),
                ),
                const SizedBox(height: AppDimensions.cardSpacing),
                const QuickActionsCard(),
                const SizedBox(height: AppDimensions.xxl),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
