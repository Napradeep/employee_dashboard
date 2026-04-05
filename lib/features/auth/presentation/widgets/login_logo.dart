import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';

class LoginLogoSection extends StatelessWidget {
  const LoginLogoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Animate(
          effects: const [
            FadeEffect(duration: Duration(milliseconds: 700)),
            ScaleEffect(
              begin: Offset(0.6, 0.6),
              end: Offset(1, 1),
              duration: Duration(milliseconds: 700),
              curve: Curves.elasticOut,
            ),
          ],
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.4),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: const Icon(
              Icons.dashboard_rounded,
              color: Colors.white,
              size: 40,
            ),
          ),
        ),
        const SizedBox(height: AppDimensions.lg),
        Animate(
          effects: const [
            FadeEffect(delay: Duration(milliseconds: 300), duration: Duration(milliseconds: 500)),
            SlideEffect(
              delay: Duration(milliseconds: 500),
              begin: Offset(0, 0.3),
              end: Offset.zero,
              duration: Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
            ),
            ShimmerEffect(
              delay: Duration(milliseconds: 1200),
              duration: Duration(milliseconds: 1500),
              color: Colors.white12,
            ),
          ],
          child: Column(
            children: [
              Text(
                AppStrings.welcomeBack,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: AppDimensions.xs),
              Text(
                AppStrings.loginSubtitle,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
