import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../domain_selection/providers/career_provider.dart';
import '../providers/skills_provider.dart';

/// ============================================================
/// SKILLS & CERTIFICATIONS RECOMMENDATION SCREEN
/// ============================================================
///
/// For the currently selected career domain:
/// - Lists required skills
/// - Suggests certifications with platform name
/// Data is loaded from Firestore via `SkillsProvider`.
/// ============================================================

class SkillsRecommendationScreen extends StatefulWidget {
  const SkillsRecommendationScreen({super.key});

  @override
  State<SkillsRecommendationScreen> createState() =>
      _SkillsRecommendationScreenState();
}

class _SkillsRecommendationScreenState
    extends State<SkillsRecommendationScreen> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadDataIfNeeded();
  }

  Future<void> _loadDataIfNeeded() async {
    final careerProvider = context.read<CareerProvider>();
    final skillsProvider = context.read<SkillsProvider>();
    final domain = careerProvider.selectedDomain;

    if (domain != null && skillsProvider.current == null) {
      await skillsProvider.loadForDomain(domain.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Skills & Certifications'),
        centerTitle: true,
      ),
      body: Consumer2<CareerProvider, SkillsProvider>(
        builder: (context, careerProvider, skillsProvider, _) {
          final domain = careerProvider.selectedDomain;

          if (domain == null) {
            return const Center(
              child: Text('Please select a career domain first.'),
            );
          }

          if (skillsProvider.isLoading && skillsProvider.current == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = skillsProvider.current;

          return RefreshIndicator(
            onRefresh: () async => skillsProvider.loadForDomain(domain.id),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                // Header card with domain info
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: domain.color.withAlpha(26),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            domain.icon,
                            color: domain.color,
                            size: 32,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                domain.title,
                                style: AppTheme.headlineSmall,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Recommended skills & certifications for this path',
                                style: AppTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Skills card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.bolt_outlined,
                                color: AppTheme.primaryColor),
                            const SizedBox(width: 8),
                            Text(
                              'Core Skills',
                              style: AppTheme.headlineSmall,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (data == null || data.skills.isEmpty)
                          Text(
                            'Skills recommendations will appear here.',
                            style: AppTheme.bodyMedium,
                          )
                        else
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: data.skills
                                .map(
                                  (s) => Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 4),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text('• ',
                                            style: TextStyle(fontSize: 16)),
                                        Expanded(
                                          child: Text(
                                            s,
                                            style: AppTheme.bodyMedium,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Certifications card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.verified_outlined,
                                color: AppTheme.successColor),
                            const SizedBox(width: 8),
                            Text(
                              'Recommended Certifications',
                              style: AppTheme.headlineSmall,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (data == null || data.certifications.isEmpty)
                          Text(
                            'Certification suggestions will appear here.',
                            style: AppTheme.bodyMedium,
                          )
                        else
                          Column(
                            children: data.certifications
                                .map(
                                  (c) => Container(
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 6),
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade50,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: Colors.grey.shade200,
                                      ),
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Icon(
                                          Icons.school_outlined,
                                          size: 20,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                c.name,
                                                style:
                                                    AppTheme.bodyLarge.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 4,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: AppTheme.primaryColor
                                                      .withAlpha(15),
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: Text(
                                                  c.platform,
                                                  style: AppTheme.bodySmall
                                                      .copyWith(
                                                    color:
                                                        AppTheme.primaryColor,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
