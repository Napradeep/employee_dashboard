import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';

class QuickActionsCard extends StatelessWidget {
  const QuickActionsCard({super.key});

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
