import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../models/career_domain.dart';

/// ============================================================
/// CAREER CARD WIDGET
/// ============================================================
///
/// Displays a career domain as a selectable card.
/// Used in the career selection screen.
/// ============================================================

class CareerCard extends StatelessWidget {
  final CareerDomain domain;
  final bool isSelected;
  final VoidCallback onTap;

  const CareerCard({
    super.key,
    required this.domain,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: isSelected ? domain.color.withAlpha(26) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? domain.color : Colors.grey.shade200,
          width: isSelected ? 2 : 1,
        ),
        boxShadow: isSelected
            ? [
                BoxShadow(
                    color: domain.color.withAlpha(51),
                    blurRadius: 12,
                    offset: const Offset(0, 4))
              ]
            : [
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
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: domain.color.withAlpha(isSelected ? 51 : 26),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(domain.icon, color: domain.color, size: 28),
                ),
                const SizedBox(height: 12),

                // Title
                Text(
                  domain.title,
                  style: AppTheme.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isSelected ? domain.color : Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),

                // Time
                Text(domain.timeToJobReady,
                    style: AppTheme.bodySmall, textAlign: TextAlign.center),

                // Selected indicator
                if (isSelected) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                        color: domain.color,
                        borderRadius: BorderRadius.circular(12)),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check, color: Colors.white, size: 14),
                        SizedBox(width: 4),
                        Text('Selected',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
