import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../models/roadmap.dart';
import 'skill_chip.dart';

/// ============================================================
/// ROADMAP STEP CARD WIDGET
/// ============================================================
///
/// Displays a roadmap step in timeline format.
/// Shows step details, skills, and completion status.
/// ============================================================

class RoadmapStepCard extends StatelessWidget {
  final RoadmapStep step;
  final int stepNumber;
  final bool isCompleted;
  final bool isExpanded;
  final bool isLast;
  final VoidCallback onTap;
  final VoidCallback onToggleComplete;

  const RoadmapStepCard({
    super.key,
    required this.step,
    required this.stepNumber,
    required this.isCompleted,
    required this.isExpanded,
    required this.isLast,
    required this.onTap,
    required this.onToggleComplete,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Timeline indicator
          SizedBox(
            width: 40,
            child: Column(
              children: [
                GestureDetector(
                  onTap: onToggleComplete,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: isCompleted ? AppTheme.successColor : Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: isCompleted
                              ? AppTheme.successColor
                              : AppTheme.primaryColor,
                          width: 2),
                      boxShadow: isCompleted
                          ? [
                              BoxShadow(
                                  color: AppTheme.successColor.withAlpha(77),
                                  blurRadius: 8)
                            ]
                          : null,
                    ),
                    child: Center(
                      child: isCompleted
                          ? const Icon(Icons.check,
                              color: Colors.white, size: 20)
                          : Text('$stepNumber',
                              style: AppTheme.bodyLarge.copyWith(
                                  color: AppTheme.primaryColor,
                                  fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: isCompleted
                          ? AppTheme.successColor
                          : Colors.grey.shade300,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 16),

          // Card content
          Expanded(
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  decoration: BoxDecoration(
                    color: isCompleted
                        ? AppTheme.successColor.withAlpha(13)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                        color: isCompleted
                            ? AppTheme.successColor.withAlpha(77)
                            : Colors.grey.shade200),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withAlpha(13),
                          blurRadius: 8,
                          offset: const Offset(0, 2))
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: onTap,
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        step.title,
                                        style: AppTheme.bodyLarge.copyWith(
                                          fontWeight: FontWeight.w600,
                                          decoration: isCompleted
                                              ? TextDecoration.lineThrough
                                              : null,
                                          color: isCompleted
                                              ? Colors.grey.shade600
                                              : Colors.black87,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Icon(Icons.schedule_outlined,
                                              size: 14,
                                              color: Colors.grey.shade500),
                                          const SizedBox(width: 4),
                                          Text('${step.durationWeeks} weeks',
                                              style: AppTheme.bodySmall),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                AnimatedRotation(
                                  duration: const Duration(milliseconds: 200),
                                  turns: isExpanded ? 0.5 : 0,
                                  child: Icon(Icons.keyboard_arrow_down,
                                      color: Colors.grey.shade400),
                                ),
                              ],
                            ),

                            // Expanded content
                            if (isExpanded) ...[
                              const SizedBox(height: 16),
                              const Divider(),
                              const SizedBox(height: 12),
                              Text(step.description,
                                  style: AppTheme.bodyMedium),
                              const SizedBox(height: 16),

                              // Skills
                              if (step.skills.isNotEmpty) ...[
                                Text('Skills to Learn',
                                    style: AppTheme.bodyMedium
                                        .copyWith(fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: step.skills
                                      .map((s) => SkillChip(label: s))
                                      .toList(),
                                ),
                                const SizedBox(height: 16),
                              ],

                              // Resources
                              if (step.resources.isNotEmpty) ...[
                                Text('Resources',
                                    style: AppTheme.bodyMedium
                                        .copyWith(fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                ...step.resources.map((r) => Padding(
                                      padding: const EdgeInsets.only(bottom: 4),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.link,
                                              size: 16,
                                              color: AppTheme.primaryColor),
                                          const SizedBox(width: 8),
                                          Expanded(
                                              child: Text(r,
                                                  style: AppTheme.bodySmall
                                                      .copyWith(
                                                          color: AppTheme
                                                              .primaryColor))),
                                        ],
                                      ),
                                    )),
                                const SizedBox(height: 16),
                              ],

                              // Tips
                              if (step.tips.isNotEmpty)
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryColor.withAlpha(13),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.lightbulb_outline,
                                          size: 18,
                                          color: AppTheme.primaryColor),
                                      const SizedBox(width: 8),
                                      Expanded(
                                          child: Text(step.tips,
                                              style: AppTheme.bodySmall
                                                  .copyWith(
                                                      color: AppTheme
                                                          .primaryColor))),
                                    ],
                                  ),
                                ),
                              const SizedBox(height: 16),

                              // Complete Button
                              SizedBox(
                                width: double.infinity,
                                child: isCompleted
                                    ? OutlinedButton.icon(
                                        onPressed: onToggleComplete,
                                        icon: const Icon(Icons.undo),
                                        label: const Text('Mark Incomplete'))
                                    : ElevatedButton.icon(
                                        onPressed: onToggleComplete,
                                        icon: const Icon(Icons.check),
                                        label: const Text('Mark Complete')),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                if (!isLast) const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
