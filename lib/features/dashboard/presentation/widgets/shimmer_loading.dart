import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';

class ShimmerLoading extends StatelessWidget {
  final double? width;
  final double? height;
  final double borderRadius;

  const ShimmerLoading({
    super.key,
    this.width,
    this.height = 16,
    this.borderRadius = AppDimensions.radiusSm,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.shimmerBase,
      highlightColor: AppColors.shimmerHighlight,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.shimmerBase,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

/// Full dashboard shimmer skeleton shown while loading
class DashboardShimmer extends StatelessWidget {
  const DashboardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.screenPaddingH,
        vertical: AppDimensions.screenPaddingV,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting header shimmer
          Row(
            children: [
              const ShimmerLoading(width: 56, height: 56, borderRadius: 28),
              const SizedBox(width: AppDimensions.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ShimmerLoading(width: 120, height: 14),
                    const SizedBox(height: 6),
                    ShimmerLoading(width: MediaQuery.of(context).size.width * 0.4, height: 22),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.sectionSpacing),
          // Stat cards shimmer row
          LayoutBuilder(
            builder: (context, constraints) {
              int crossAxisCount = 2;
              if (constraints.maxWidth > 800) {
                crossAxisCount = 4;
              } else if (constraints.maxWidth > 550) {
                crossAxisCount = 3;
              }
              final width = (constraints.maxWidth - (AppDimensions.cardSpacing * (crossAxisCount - 1))) / crossAxisCount;

              return Wrap(
                spacing: AppDimensions.cardSpacing,
                runSpacing: AppDimensions.cardSpacing,
                children: List.generate(
                  4,
                  (_) => ShimmerLoading(
                    width: width,
                    height: 140, // Responsive height proxy
                    borderRadius: AppDimensions.radiusLg,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: AppDimensions.sectionSpacing),
          // Section shimmers
          for (int i = 0; i < 3; i++) ...[
            const ShimmerLoading(height: 80, borderRadius: AppDimensions.radiusLg),
            const SizedBox(height: AppDimensions.cardSpacing),
          ],
        ],
      ),
    );
  }
}
