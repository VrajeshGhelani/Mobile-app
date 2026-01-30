import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

/// ============================================================
/// CUSTOM PROGRESS INDICATOR WIDGET
/// ============================================================
/// 
/// Reusable progress bar with customizable colors and animations.
/// ============================================================

class CustomProgressIndicator extends StatelessWidget {
  final double progress;
  final double height;
  final Color? color;
  final Color? backgroundColor;
  final bool showPercentage;

  const CustomProgressIndicator({
    super.key,
    required this.progress,
    this.height = 8,
    this.color,
    this.backgroundColor,
    this.showPercentage = false,
  });

  @override
  Widget build(BuildContext context) {
    final progressColor = color ?? _getColorForProgress(progress);
    final bgColor = backgroundColor ?? Colors.grey.shade200;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(height / 2),
          child: TweenAnimationBuilder<double>(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            tween: Tween<double>(begin: 0, end: progress),
            builder: (context, value, child) {
              return Stack(
                children: [
                  Container(height: height, width: double.infinity, color: bgColor),
                  FractionallySizedBox(
                    widthFactor: value.clamp(0.0, 1.0),
                    child: Container(
                      height: height,
                      decoration: BoxDecoration(
                        color: progressColor,
                        borderRadius: BorderRadius.circular(height / 2),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        if (showPercentage) ...[
          const SizedBox(height: 4),
          Text(
            '${(progress * 100).round()}%',
            style: AppTheme.bodySmall.copyWith(color: progressColor, fontWeight: FontWeight.w600),
          ),
        ],
      ],
    );
  }

  Color _getColorForProgress(double progress) {
    if (progress >= 0.75) return AppTheme.successColor;
    if (progress >= 0.5) return AppTheme.primaryColor;
    if (progress >= 0.25) return AppTheme.warningColor;
    return Colors.grey;
  }
}

/// Step-based progress indicator
class StepProgressIndicator extends StatelessWidget {
  final int totalSteps;
  final int completedSteps;
  final Color? activeColor;
  final Color? inactiveColor;

  const StepProgressIndicator({
    super.key,
    required this.totalSteps,
    required this.completedSteps,
    this.activeColor,
    this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    final active = activeColor ?? AppTheme.primaryColor;
    final inactive = inactiveColor ?? Colors.grey.shade300;

    return Row(
      children: List.generate(totalSteps, (index) {
        final isCompleted = index < completedSteps;
        final isLast = index == totalSteps - 1;

        return Expanded(
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 24,
                height: 24,
                decoration: BoxDecoration(color: isCompleted ? active : inactive, shape: BoxShape.circle),
                child: isCompleted
                    ? const Icon(Icons.check, color: Colors.white, size: 14)
                    : Center(child: Text('${index + 1}', style: AppTheme.bodySmall.copyWith(color: Colors.white, fontWeight: FontWeight.w600))),
              ),
              if (!isLast)
                Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 2,
                    color: isCompleted ? active : inactive,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}
