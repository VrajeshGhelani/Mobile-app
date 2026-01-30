import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../widgets/roadmap_step_card.dart';
import '../../domain_selection/providers/career_provider.dart';
import '../../progress_tracking/providers/progress_provider.dart';

/// ============================================================
/// ROADMAP DETAIL SCREEN
/// ============================================================
///
/// Displays the step-by-step career roadmap in timeline format.
/// Allows marking steps as complete and viewing details.
/// ============================================================

class RoadmapDetailScreen extends StatefulWidget {
  const RoadmapDetailScreen({super.key});

  @override
  State<RoadmapDetailScreen> createState() => _RoadmapDetailScreenState();
}

class _RoadmapDetailScreenState extends State<RoadmapDetailScreen> {
  int? _expandedStepIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Career Roadmap'),
        actions: [
          Consumer<ProgressProvider>(
            builder: (context, progress, _) {
              final total = context.read<CareerProvider>().totalSteps;
              final percentage = progress.getProgressPercentage(total);
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Center(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withAlpha(26),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('${percentage.round()}%',
                        style: AppTheme.bodyLarge.copyWith(
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer2<CareerProvider, ProgressProvider>(
        builder: (context, careerProvider, progressProvider, _) {
          final roadmap = careerProvider.currentRoadmap;
          final domain = careerProvider.selectedDomain;

          if (roadmap == null || domain == null) {
            return const Center(child: Text('No roadmap available'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Roadmap Header
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: domain.color.withAlpha(26),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(domain.icon,
                                  color: domain.color, size: 32),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(roadmap.title,
                                      style: AppTheme.headlineSmall),
                                  Text(domain.title,
                                      style: AppTheme.bodyMedium
                                          .copyWith(color: domain.color)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(roadmap.description, style: AppTheme.bodyMedium),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            _buildChip(Icons.schedule_outlined,
                                '${roadmap.durationMonths} months'),
                            const SizedBox(width: 12),
                            _buildChip(Icons.layers_outlined,
                                '${roadmap.steps.length} steps'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Timeline Steps
                Text('Your Learning Path', style: AppTheme.headlineSmall),
                const SizedBox(height: 16),

                ...roadmap.steps.asMap().entries.map((entry) {
                  final index = entry.key;
                  final step = entry.value;
                  return RoadmapStepCard(
                    step: step,
                    stepNumber: index + 1,
                    isCompleted: progressProvider.isStepCompleted(index),
                    isExpanded: _expandedStepIndex == index,
                    isLast: index == roadmap.steps.length - 1,
                    onTap: () => setState(() => _expandedStepIndex =
                        _expandedStepIndex == index ? null : index),
                    onToggleComplete: () async {
                      await progressProvider.toggleStepCompletion(
                          index, roadmap.steps.length);
                      if (progressProvider.newlyEarnedMilestone != null &&
                          mounted) {
                        _showMilestoneDialog(progressProvider);
                      }
                    },
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
          color: Colors.grey.shade100, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.grey.shade600),
          const SizedBox(width: 4),
          Text(label, style: AppTheme.bodySmall),
        ],
      ),
    );
  }

  void _showMilestoneDialog(ProgressProvider provider) {
    final milestone = provider.newlyEarnedMilestone!;
    final color = Color(
        int.parse('FF${milestone.colorHex.replaceAll('#', '')}', radix: 16));

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                  color: color.withAlpha(26), shape: BoxShape.circle),
              child: Icon(Icons.emoji_events, color: color, size: 60),
            ),
            const SizedBox(height: 24),
            Text('Achievement Unlocked!', style: AppTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(milestone.title,
                style: AppTheme.headlineMedium.copyWith(color: color)),
            const SizedBox(height: 8),
            Text(milestone.description,
                style: AppTheme.bodyMedium, textAlign: TextAlign.center),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                provider.clearNewlyEarnedMilestone();
                Navigator.pop(ctx);
              },
              child: const Text('Awesome!'),
            ),
          ],
        ),
      ),
    );
  }
}
