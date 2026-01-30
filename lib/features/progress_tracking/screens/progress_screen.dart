import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../core/theme/app_theme.dart';
import '../../../models/milestone.dart';
import '../../domain_selection/providers/career_provider.dart';
import '../providers/progress_provider.dart';

/// ============================================================
/// PROGRESS SCREEN
/// ============================================================
///
/// Displays user's overall progress and milestones.
/// Shows earned and upcoming achievements.
/// ============================================================

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Progress')),
      body: Consumer2<ProgressProvider, CareerProvider>(
        builder: (context, progressProvider, careerProvider, _) {
          final totalSteps = careerProvider.totalSteps;
          final completedCount = progressProvider.completedCount;
          final percentage = progressProvider.getProgressPercentage(totalSteps);
          final earned = progressProvider.earnedMilestones;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Progress Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        CircularPercentIndicator(
                          radius: 80,
                          lineWidth: 14,
                          percent: percentage / 100,
                          center: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('${percentage.round()}%',
                                  style: AppTheme.headlineLarge
                                      .copyWith(color: AppTheme.primaryColor)),
                              Text('Complete', style: AppTheme.bodySmall),
                            ],
                          ),
                          progressColor: AppTheme.primaryColor,
                          backgroundColor: AppTheme.primaryColor.withAlpha(26),
                          circularStrokeCap: CircularStrokeCap.round,
                          animation: true,
                        ),
                        const SizedBox(height: 24),
                        Text('$completedCount of $totalSteps steps completed',
                            style: AppTheme.bodyLarge),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Stats Row
                Row(
                  children: [
                    Expanded(
                        child: _buildStatCard(Icons.check_circle_outline,
                            '$completedCount', 'Done', AppTheme.successColor)),
                    const SizedBox(width: 12),
                    Expanded(
                        child: _buildStatCard(
                            Icons.pending_outlined,
                            '${totalSteps - completedCount}',
                            'Left',
                            AppTheme.warningColor)),
                    const SizedBox(width: 12),
                    Expanded(
                        child: _buildStatCard(
                            Icons.emoji_events_outlined,
                            '${earned.length}',
                            'Badges',
                            AppTheme.primaryColor)),
                  ],
                ),
                const SizedBox(height: 32),

                // Earned Milestones
                Text('Earned Achievements', style: AppTheme.headlineSmall),
                const SizedBox(height: 16),
                if (earned.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Icon(Icons.emoji_events_outlined,
                              size: 64, color: Colors.grey.shade400),
                          const SizedBox(height: 16),
                          Text('No achievements yet',
                              style: AppTheme.bodyLarge),
                          Text('Complete steps to earn badges!',
                              style: AppTheme.bodyMedium),
                        ],
                      ),
                    ),
                  )
                else
                  ...earned.map((m) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _buildMilestoneCard(m, isEarned: true),
                      )),
                const SizedBox(height: 24),

                // Upcoming Milestones
                Text('Upcoming Achievements', style: AppTheme.headlineSmall),
                const SizedBox(height: 16),
                ...DefaultMilestones.all
                    .where((m) => !progressProvider.isMilestoneEarned(m.id))
                    .map((m) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _buildMilestoneCard(m, isEarned: false),
                        )),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatCard(
      IconData icon, String value, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: color.withAlpha(26), borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(value, style: AppTheme.headlineSmall.copyWith(color: color)),
          Text(label, style: AppTheme.bodySmall),
        ],
      ),
    );
  }

  Widget _buildMilestoneCard(Milestone milestone, {required bool isEarned}) {
    final color = Color(
        int.parse('FF${milestone.colorHex.replaceAll('#', '')}', radix: 16));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: isEarned ? color.withAlpha(38) : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(Icons.emoji_events,
                  color: isEarned ? color : Colors.grey.shade400, size: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(milestone.title,
                      style: AppTheme.bodyLarge.copyWith(
                          fontWeight: FontWeight.w600,
                          color: isEarned
                              ? Colors.black87
                              : Colors.grey.shade600)),
                  Text(milestone.description,
                      style: AppTheme.bodySmall.copyWith(
                          color: isEarned
                              ? Colors.black54
                              : Colors.grey.shade500)),
                ],
              ),
            ),
            if (isEarned)
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: AppTheme.successColor.withAlpha(26),
                    shape: BoxShape.circle),
                child: const Icon(Icons.check,
                    color: AppTheme.successColor, size: 20),
              ),
          ],
        ),
      ),
    );
  }
}
