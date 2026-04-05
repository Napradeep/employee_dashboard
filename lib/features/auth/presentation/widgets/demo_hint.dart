import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';

class DemoHint extends StatelessWidget {
  final VoidCallback onTap;

  const DemoHint({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: const [
        FadeEffect(delay: Duration(milliseconds: 800), duration: Duration(milliseconds: 500)),
      ],
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.surfaceVariant,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
            border: Border.all(color: AppColors.border, width: 0.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.info_outline, color: AppColors.accent, size: 16),
              const SizedBox(width: 8),
              Text(
                'Demo: admin@veda.com / Admin@123X  (tap)',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
