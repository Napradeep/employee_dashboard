import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import 'primary_button.dart';

class NotFoundPage extends StatelessWidget {
  final Exception? error;
  
  const NotFoundPage({super.key, this.error});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(AppDimensions.lg),
                decoration: BoxDecoration(
                  color: AppColors.warning.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.explore_off_rounded,
                  color: AppColors.warning,
                  size: AppDimensions.iconXl * 1.5,
                ),
              ),
              const SizedBox(height: AppDimensions.xl),
              const Text(
                '404',
                style: TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: AppDimensions.sm),
              Text(
                'Oops! The page you were looking for doesn\'t exist.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                textAlign: TextAlign.center,
              ),
              if (error != null) ...[
                const SizedBox(height: AppDimensions.sm),
                Text(
                  error.toString(),
                  style: const TextStyle(color: AppColors.error, fontSize: 10),
                  textAlign: TextAlign.center,
                ),
              ],
              const SizedBox(height: AppDimensions.xxl),
              SizedBox(
                width: 200,
                child: PrimaryGradientButton(
                  text: 'Go Home',
                  onPressed: () => context.go('/login'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
