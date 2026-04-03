import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';

class ExpandableCard extends StatefulWidget {
  final String title;
  final String? subtitle;
  final IconData headerIcon;
  final Widget content;
  final bool initiallyExpanded;
  final Color? iconColor;
  final int animationDelay;

  const ExpandableCard({
    super.key,
    required this.title,
    this.subtitle,
    required this.headerIcon,
    required this.content,
    this.initiallyExpanded = false,
    this.iconColor,
    this.animationDelay = 0,
  });

  @override
  State<ExpandableCard> createState() => _ExpandableCardState();
}

class _ExpandableCardState extends State<ExpandableCard>
    with SingleTickerProviderStateMixin {
  late bool _isExpanded;
  late AnimationController _controller;
  late Animation<double> _iconRotation;
  late Animation<double> _expansionAnim;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _iconRotation = Tween<double>(begin: 0, end: 0.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _expansionAnim = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    if (_isExpanded) _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: [
        FadeEffect(
          delay: Duration(milliseconds: widget.animationDelay),
          duration: const Duration(milliseconds: 500),
        ),
        SlideEffect(
          delay: Duration(milliseconds: widget.animationDelay),
          duration: const Duration(milliseconds: 500),
          begin: const Offset(0, 0.2),
          end: Offset.zero,
          curve: Curves.easeOutCubic,
        ),
      ],
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          border: Border.all(color: AppColors.border, width: 0.5),
        ),
        child: Column(
          children: [
            // ── Header ─────────────────────────────────────────────────────
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: _toggle,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(AppDimensions.radiusLg),
                  topRight: const Radius.circular(AppDimensions.radiusLg),
                  bottomLeft: Radius.circular(
                      _isExpanded ? 0 : AppDimensions.radiusLg),
                  bottomRight: Radius.circular(
                      _isExpanded ? 0 : AppDimensions.radiusLg),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.md,
                    vertical: AppDimensions.md,
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: (widget.iconColor ?? AppColors.primary)
                              .withValues(alpha: 0.15),
                          borderRadius:
                              BorderRadius.circular(AppDimensions.radiusSm),
                        ),
                        child: Icon(
                          widget.headerIcon,
                          color: widget.iconColor ?? AppColors.primary,
                          size: AppDimensions.iconSm + 2,
                        ),
                      ),
                      const SizedBox(width: AppDimensions.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.title,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (widget.subtitle != null) ...[
                              const SizedBox(height: 2),
                              Text(
                                widget.subtitle!,
                                style: const TextStyle(
                                  color: AppColors.textHint,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      RotationTransition(
                        turns: _iconRotation,
                        child: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: AppColors.textSecondary,
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Divider (only when expanded) ────────────────────────────────
            SizeTransition(
              sizeFactor: _expansionAnim,
              child: Column(
                children: [
                  const Divider(height: 1, color: AppColors.divider),
                  // ── Content ───────────────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.all(AppDimensions.md),
                    child: widget.content,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
