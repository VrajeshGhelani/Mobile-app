import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../widgets/career_card.dart';
import '../../profile/providers/user_provider.dart';
import '../providers/career_provider.dart';

/// ============================================================
/// CAREER SELECTION SCREEN
/// ============================================================
/// 
/// Screen for choosing a career path from available domains.
/// Part of the onboarding flow.
/// ============================================================

class CareerSelectionScreen extends StatefulWidget {
  const CareerSelectionScreen({super.key});

  @override
  State<CareerSelectionScreen> createState() => _CareerSelectionScreenState();
}

class _CareerSelectionScreenState extends State<CareerSelectionScreen> {
  String? _selectedDomainId;

  static const List<String> _preferredDomainOrder = [
    'software_developer',
    'data_scientist',
    'cybersecurity_analyst',
    'ui_ux_designer',
    'cloud_engineer',
  ];

  Future<void> _handleSelectCareer() async {
    if (_selectedDomainId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a career path'), backgroundColor: AppTheme.errorColor),
      );
      return;
    }

    final userProvider = context.read<UserProvider>();
    final careerProvider = context.read<CareerProvider>();

    final success = await userProvider.selectCareerDomain(_selectedDomainId!);

    if (!mounted) return;

    if (success) {
      await careerProvider.selectCareerDomain(_selectedDomainId!);
      if (!mounted) return;
      AppRoutes.navigateAndClearStack(context, AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Choose Your Career Path', style: AppTheme.headlineLarge),
                  const SizedBox(height: 8),
                  Text('Select the career you want to pursue', style: AppTheme.bodyMedium),
                ],
              ),
            ),

            // Career Grid
            Expanded(
              child: Consumer<CareerProvider>(
                builder: (context, provider, _) {
                  if (provider.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  // Prefer showing exactly the 5 requested domains (in order) when present.
                  // Fallback: show whatever is available in Firestore.
                  final preferred = <dynamic>[];
                  for (final id in _preferredDomainOrder) {
                    final match = provider.getCareerDomainById(id);
                    if (match != null) preferred.add(match);
                  }
                  final domainsToShow =
                      preferred.isNotEmpty ? preferred.cast() : provider.careerDomains;

                  return GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.85,
                    ),
                    itemCount: domainsToShow.length,
                    itemBuilder: (context, index) {
                      final domain = domainsToShow[index];
                      return CareerCard(
                        domain: domain,
                        isSelected: _selectedDomainId == domain.id,
                        onTap: () => setState(() => _selectedDomainId = domain.id),
                      );
                    },
                  );
                },
              ),
            ),

            // Continue Button
            Padding(
              padding: const EdgeInsets.all(24),
              child: Consumer<UserProvider>(
                builder: (context, user, _) {
                  return ElevatedButton(
                    onPressed: user.isLoading ? null : _handleSelectCareer,
                    child: user.isLoading
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                        : const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Start My Journey'), SizedBox(width: 8), Icon(Icons.arrow_forward, size: 20)]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
