import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

/// ============================================================
/// SKILL CHIP WIDGET
/// ============================================================
///
/// Displays a skill as a styled chip/tag.
/// Used in roadmap steps and career descriptions.
/// ============================================================

class SkillChip extends StatelessWidget {
  final String label;
  final Color? color;
  final bool isSelected;
  final VoidCallback? onTap;

  const SkillChip({
    super.key,
    required this.label,
    this.color,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final chipColor = color ?? AppTheme.primaryColor;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? chipColor : chipColor.withAlpha(26),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: chipColor.withAlpha(77)),
        ),
        child: Text(
          label,
          style: AppTheme.bodySmall.copyWith(
            color: isSelected ? Colors.white : chipColor,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
