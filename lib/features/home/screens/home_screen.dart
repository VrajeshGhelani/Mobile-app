import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../authentication/providers/auth_provider.dart';
import '../../profile/providers/user_provider.dart';
import '../../domain_selection/providers/career_provider.dart';
import '../../progress_tracking/providers/progress_provider.dart';

/// ============================================================
/// HOME SCREEN
/// ============================================================
///
/// Main dashboard of the CareerCoach app.
/// Shows progress overview and quick actions.
/// ============================================================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final userProvider = context.read<UserProvider>();
    final careerProvider = context.read<CareerProvider>();
    final progressProvider = context.read<ProgressProvider>();
    final authProvider = context.read<AuthProvider>();

    if (careerProvider.careerDomains.isEmpty) await careerProvider.initialize();

    if (userProvider.user?.selectedCareerDomainId != null) {
      await careerProvider
          .selectCareerDomain(userProvider.user!.selectedCareerDomainId!);
      if (careerProvider.currentRoadmap != null) {
        await progressProvider.loadProgress(
          authProvider.userId!,
          careerProvider.currentRoadmap!.id,
          userProvider.user!.selectedCareerDomainId!,
        );
      }
    }
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
    switch (index) {
      case 1:
        AppRoutes.navigateTo(context, AppRoutes.roadmapDetail);
        break;
      case 2:
        AppRoutes.navigateTo(context, AppRoutes.progress);
        break;
      case 3:
        AppRoutes.navigateTo(context, AppRoutes.profile);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildProgressCard(),
              const SizedBox(height: 24),
              Text('Quick Actions', style: AppTheme.headlineSmall),
              const SizedBox(height: 16),
              _buildQuickActions(),
              const SizedBox(height: 24),
              _buildCurrentStep(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.map_outlined),
              activeIcon: Icon(Icons.map),
              label: 'Roadmap'),
          BottomNavigationBarItem(
              icon: Icon(Icons.trending_up_outlined),
              activeIcon: Icon(Icons.trending_up),
              label: 'Progress'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outlined),
              activeIcon: Icon(Icons.person),
              label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Consumer2<UserProvider, CareerProvider>(
      builder: (context, userProvider, careerProvider, _) {
        final firstName =
            userProvider.user?.fullName.split(' ').first ?? 'User';
        final career = careerProvider.selectedDomain;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hello, $firstName!', style: AppTheme.headlineMedium),
                if (career != null)
                  Container(
                    margin: const EdgeInsets.only(top: 8),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                        color: career.color.withAlpha(26),
                        borderRadius: BorderRadius.circular(20)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(career.icon, size: 16, color: career.color),
                        const SizedBox(width: 8),
                        Text(career.title,
                            style: AppTheme.bodyMedium.copyWith(
                                color: career.color,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
              ],
            ),
            GestureDetector(
              onTap: () => AppRoutes.navigateTo(context, AppRoutes.profile),
              child: CircleAvatar(
                radius: 24,
                backgroundColor: AppTheme.primaryColor.withAlpha(26),
                child: Text(firstName[0].toUpperCase(),
                    style: const TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 20)),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildProgressCard() {
    return Consumer2<ProgressProvider, CareerProvider>(
      builder: (context, progressProvider, careerProvider, _) {
        final totalSteps = careerProvider.totalSteps;
        final completed = progressProvider.completedCount;
        final percentage = progressProvider.getProgressPercentage(totalSteps);

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                CircularPercentIndicator(
                  radius: 50,
                  lineWidth: 10,
                  percent: percentage / 100,
                  center: Text('${percentage.round()}%',
                      style: AppTheme.headlineSmall
                          .copyWith(color: AppTheme.primaryColor)),
                  progressColor: AppTheme.primaryColor,
                  backgroundColor: AppTheme.primaryColor.withAlpha(26),
                  circularStrokeCap: CircularStrokeCap.round,
                  animation: true,
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your Progress', style: AppTheme.headlineSmall),
                      const SizedBox(height: 8),
                      Text('$completed of $totalSteps steps',
                          style: AppTheme.bodyMedium),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(
                        value: totalSteps > 0 ? completed / totalSteps : 0,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                            AppTheme.successColor),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildQuickActions() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                Icons.map_outlined,
                'View Roadmap',
                AppTheme.primaryColor,
                () => AppRoutes.navigateTo(context, AppRoutes.roadmapDetail),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildActionCard(
                Icons.emoji_events_outlined,
                'Milestones',
                AppTheme.warningColor,
                () => AppRoutes.navigateTo(context, AppRoutes.progress),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                Icons.lightbulb_outline,
                'Skills & Certs',
                AppTheme.infoColor,
                () => AppRoutes.navigateTo(
                  context,
                  AppRoutes.skillsRecommendations,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(
      IconData icon, String label, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withAlpha(26),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withAlpha(51)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(label,
                style: AppTheme.bodyLarge
                    .copyWith(color: color, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentStep() {
    return Consumer2<CareerProvider, ProgressProvider>(
      builder: (context, careerProvider, progressProvider, _) {
        final roadmap = careerProvider.currentRoadmap;
        if (roadmap == null || roadmap.steps.isEmpty) {
          return const SizedBox.shrink();
        }

        int nextStepIndex = 0;
        for (int i = 0; i < roadmap.steps.length; i++) {
          if (!progressProvider.isStepCompleted(i)) {
            nextStepIndex = i;
            break;
          }
        }

        final currentStep = roadmap.steps[nextStepIndex];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Current Focus', style: AppTheme.headlineSmall),
            const SizedBox(height: 16),
            Card(
              child: InkWell(
                onTap: () =>
                    AppRoutes.navigateTo(context, AppRoutes.roadmapDetail),
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withAlpha(26),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text('${nextStepIndex + 1}',
                            style: AppTheme.headlineSmall
                                .copyWith(color: AppTheme.primaryColor)),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(currentStep.title,
                                style: AppTheme.bodyLarge
                                    .copyWith(fontWeight: FontWeight.w600)),
                            Text('${currentStep.durationWeeks} weeks',
                                style: AppTheme.bodySmall),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios,
                          size: 16, color: Colors.grey),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
