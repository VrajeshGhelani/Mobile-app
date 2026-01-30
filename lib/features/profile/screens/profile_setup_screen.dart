import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../models/user_model.dart';
import '../../authentication/providers/auth_provider.dart';
import '../providers/user_provider.dart';

/// ============================================================
/// PROFILE SETUP SCREEN
/// ============================================================
///
/// Onboarding screen for new users to complete their profile.
/// Collects name, age, and education level.
/// ============================================================

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  String? _selectedEducation;

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  Future<void> _handleCreateProfile() async {
    if (!_formKey.currentState!.validate() || _selectedEducation == null) {
      return;
    }

    final authProvider = context.read<AuthProvider>();
    final userProvider = context.read<UserProvider>();

    final success = await userProvider.createProfile(
      uid: authProvider.userId!,
      email: authProvider.userEmail!,
      fullName: _nameController.text.trim(),
      age: int.parse(_ageController.text),
      educationLevel: _selectedEducation!,
    );

    if (!mounted) return;

    if (success) {
      AppRoutes.navigateAndClearStack(context, AppRoutes.careerSelection);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Failed to create profile'),
            backgroundColor: AppTheme.errorColor),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withAlpha(26),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(Icons.person_outline,
                            size: 40, color: AppTheme.primaryColor),
                      ),
                      const SizedBox(height: 24),
                      Text('Complete Your Profile',
                          style: AppTheme.headlineLarge),
                      const SizedBox(height: 8),
                      Text('Tell us about yourself',
                          style: AppTheme.bodyMedium),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // Name Field
                TextFormField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  validator: (v) =>
                      v == null || v.length < 2 ? 'Enter your name' : null,
                  decoration: const InputDecoration(
                      labelText: 'Full Name',
                      prefixIcon: Icon(Icons.person_outlined)),
                ),
                const SizedBox(height: 20),

                // Age Field
                TextFormField(
                  controller: _ageController,
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    final age = int.tryParse(v ?? '');
                    if (age == null || age < 16 || age > 28) {
                      return 'Age must be 16-28';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(
                      labelText: 'Age (16-28)',
                      prefixIcon: Icon(Icons.cake_outlined)),
                ),
                const SizedBox(height: 20),

                // Education Dropdown
                DropdownButtonFormField<String>(
                  initialValue: _selectedEducation,
                  decoration: const InputDecoration(
                      labelText: 'Education Level',
                      prefixIcon: Icon(Icons.school_outlined)),
                  items: EducationLevels.levels
                      .map((level) =>
                          DropdownMenuItem(value: level, child: Text(level)))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedEducation = v),
                  validator: (v) => v == null ? 'Select education level' : null,
                ),
                const SizedBox(height: 40),

                // Continue Button
                Consumer<UserProvider>(
                  builder: (context, user, _) {
                    return ElevatedButton(
                      onPressed: user.isLoading ? null : _handleCreateProfile,
                      child: user.isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: Colors.white))
                          : const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                  Text('Continue'),
                                  SizedBox(width: 8),
                                  Icon(Icons.arrow_forward, size: 20)
                                ]),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
