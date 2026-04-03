import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../domain/entities/attendance_entity.dart';

class GreetingHeader extends StatelessWidget {
  final String userName;
  final String userRole;
  final String? avatarUrl;
  final VoidCallback? onAvatarTap;
  final VoidCallback? onNotificationTap;

  const GreetingHeader({
    super.key,
    required this.userName,
    required this.userRole,
    this.avatarUrl,
    this.onAvatarTap,
    this.onNotificationTap,
  });

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  String get _firstName => userName.split(' ').first;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.screenPaddingH,
        vertical: AppDimensions.screenPaddingV,
      ),
      child: Row(
        children: [
          // Avatar
          Animate(
            effects: const [
              FadeEffect(duration: Duration(milliseconds: 600)),
              ScaleEffect(
                begin: Offset(0.7, 0.7),
                end: Offset(1, 1),
                duration: Duration(milliseconds: 600),
                curve: Curves.elasticOut,
              ),
            ],
            child: GestureDetector(
              onTap: onAvatarTap,
              child: Container(
                width: AppDimensions.avatarLg,
                height: AppDimensions.avatarLg,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.primaryGradient,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: avatarUrl != null
                    ? ClipOval(
                        child: Image.network(
                          avatarUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _initialsAvatar(),
                        ),
                      )
                    : _initialsAvatar(),
              ),
            ),
          ),
          const SizedBox(width: AppDimensions.md),
          // Greeting text
          Expanded(
            child: Animate(
              effects: const [
                FadeEffect(
                  delay: Duration(milliseconds: 200),
                  duration: Duration(milliseconds: 500),
                ),
                SlideEffect(
                  delay: Duration(milliseconds: 200),
                  begin: Offset(0.2, 0),
                  end: Offset.zero,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeOutCubic,
                ),
              ],
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$_greeting,',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _firstName,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      height: 1.1,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    userRole,
                    style: const TextStyle(
                      color: AppColors.textHint,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Notification bell
          Animate(
            effects: const [
              FadeEffect(
                delay: Duration(milliseconds: 400),
                duration: Duration(milliseconds: 400),
              ),
            ],
            child: GestureDetector(
              onTap: onNotificationTap,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                  border: Border.all(color: AppColors.border, width: 0.5),
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Icon(
                      Icons.notifications_outlined,
                      color: AppColors.textSecondary,
                      size: AppDimensions.iconMd,
                    ),
                    Positioned(
                      top: -2,
                      right: -2,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.error,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _initialsAvatar() {
    final initials = userName.isNotEmpty
        ? userName.trim().split(' ').map((e) => e.isEmpty ? '' : e[0]).take(2).join()
        : 'U';
    return Center(
      child: Text(
        initials.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Attendance mini-week bar
class AttendanceTile extends StatelessWidget {
  final AttendanceEntity attendance;

  const AttendanceTile({super.key, required this.attendance});

  @override
  Widget build(BuildContext context) {
    final statusColor = _statusColor(attendance.status);

    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.sm),
      padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.md, vertical: AppDimensions.sm + 2),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      ),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: statusColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppDimensions.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _formatDate(attendance.date),
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (attendance.checkIn != null)
                  Text(
                    '${attendance.checkIn}  →  ${attendance.checkOut ?? "--"}',
                    style: const TextStyle(
                      color: AppColors.textHint,
                      fontSize: 11,
                    ),
                  ),
              ],
            ),
          ),
          Text(
            attendance.status,
            style: TextStyle(
              color: statusColor,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (attendance.hoursWorked != null) ...[
            const SizedBox(width: AppDimensions.sm),
            Text(
              '${attendance.hoursWorked!.toStringAsFixed(1)}h',
              style: const TextStyle(
                color: AppColors.textHint,
                fontSize: 11,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'present':
        return AppColors.success;
      case 'absent':
        return AppColors.error;
      case 'weekend':
        return AppColors.textHint;
      case 'wfh':
        return AppColors.info;
      default:
        return AppColors.warning;
    }
  }

  String _formatDate(DateTime date) {
    final months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    final days = ['', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return '${days[date.weekday]}, ${date.day} ${months[date.month]} ${date.year}';
  }
}
