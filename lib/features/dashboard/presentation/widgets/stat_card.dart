import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final LinearGradient gradient;
  final int animationDelay;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.gradient,
    this.animationDelay = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: [
        FadeEffect(
          delay: Duration(milliseconds: animationDelay),
          duration: const Duration(milliseconds: 500),
        ),
        SlideEffect(
          delay: Duration(milliseconds: animationDelay),
          duration: const Duration(milliseconds: 500),
          begin: const Offset(0, 0.3),
          end: Offset.zero,
          curve: Curves.easeOutCubic,
        ),
      ],
      child: Container(
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          boxShadow: [
            BoxShadow(
              color: gradient.colors.first.withValues(alpha: 0.35),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            onTap: () {},
            splashColor: Colors.white.withValues(alpha: 0.1),
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize
                    .min, // Fits the flexible content height without overflowing
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(AppDimensions.sm),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius:
                              BorderRadius.circular(AppDimensions.radiusSm),
                        ),
                        child: Icon(
                          icon,
                          color: Colors.white,
                          size: AppDimensions.iconSm + 4,
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white.withValues(alpha: 0.6),
                        size: 12,
                      ),
                    ],
                  ),
                  const SizedBox(
                      height: AppDimensions
                          .lg), // Replaced spacer for flexible text flowing
                  Text(
                    value,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.xs),
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.65),
                      fontSize: 10,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class StatCardRow extends StatelessWidget {
  final List<StatCardData> cards;

  const StatCardRow({super.key, required this.cards});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: AppDimensions.screenPaddingH),
      child: LayoutBuilder(
        builder: (context, constraints) {
          int crossAxisCount = 2;
          if (constraints.maxWidth > 800) {
            crossAxisCount = 4;
          } else if (constraints.maxWidth > 550) {
            crossAxisCount = 3;
          }
          final width = (constraints.maxWidth -
                  (AppDimensions.cardSpacing * (crossAxisCount - 1))) /
              crossAxisCount;

          return Wrap(
            spacing: AppDimensions.cardSpacing,
            runSpacing: AppDimensions.cardSpacing,
            children: List.generate(cards.length, (index) {
              final card = cards[index];
              return SizedBox(
                width: width,
                child: StatCard(
                  title: card.title,
                  value: card.value,
                  subtitle: card.subtitle,
                  icon: card.icon,
                  gradient: AppColors.statCardGradients[
                      index % AppColors.statCardGradients.length],
                  animationDelay: index * 100,
                ),
              );
            }),
          );
        },
      ),
    );
  }
}

class StatCardData {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;

  const StatCardData({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
  });
}
