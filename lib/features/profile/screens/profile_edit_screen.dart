import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../models/user_model.dart';
import '../../domain_selection/providers/career_provider.dart';
import '../providers/user_provider.dart';

/// ============================================================
/// PROFILE EDIT SCREEN
/// ============================================================
///
/// Editable profile form backed by Firebase Firestore.
///
/// Fields:
/// - Full Name
/// - Age
/// - Education Level
/// - Interested Career Domain (selectedCareerDomainId)
///
/// Saves updates via `UserProvider.updateProfile(...)`, which persists to
/// Firestore and updates local provider state.
/// ============================================================

class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();

  String? _educationLevel;
  String? _selectedCareerDomainId;

  @override
  void initState() {
    super.initState();

    // Prefill from current provider user (already Firestore-backed).
    final user = context.read<UserProvider>().user;
    if (user != null) {
      _nameController.text = user.fullName;
      _ageController.text = user.age == 0 ? '' : user.age.toString();
      _educationLevel =
          user.educationLevel.isEmpty ? null : user.educationLevel;
      _selectedCareerDomainId = user.selectedCareerDomainId;
    }

    // Ensure career domains exist for dropdown.
    final careerProvider = context.read<CareerProvider>();
    Future.microtask(() async {
      if (!careerProvider.isInitialized) {
        await careerProvider.initialize();
      }
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    final v = value?.trim() ?? '';
    if (v.length < 2) return 'Please enter your full name';
    return null;
  }

  String? _validateAge(String? value) {
    final age = int.tryParse((value ?? '').trim());
    if (age == null) return 'Please enter a valid age';
    if (age < 16 || age > 28) return 'Age must be between 16 and 28';
    return null;
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;
    if (_educationLevel == null) {
      _showError('Please select education level');
      return;
    }

    final userProvider = context.read<UserProvider>();
    final current = userProvider.user;
    if (current == null) {
      _showError('Profile not loaded yet. Please try again.');
      return;
    }

    final fullName = _nameController.text.trim();
    final age = int.parse(_ageController.text.trim());

    final didUpdate = await userProvider.updateProfile(
      fullName: fullName == current.fullName ? null : fullName,
      age: age == current.age ? null : age,
      educationLevel:
          _educationLevel == current.educationLevel ? null : _educationLevel,
      selectedCareerDomainId:
          _selectedCareerDomainId == current.selectedCareerDomainId
              ? null
              : _selectedCareerDomainId,
    );

    if (!mounted) return;

    if (didUpdate) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Profile updated'),
          backgroundColor: AppTheme.successColor,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      Navigator.of(context).pop();
    } else {
      _showError(userProvider.errorMessage ?? 'Failed to update profile');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.errorColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final careerProvider = context.watch<CareerProvider>();
    final userProvider = context.watch<UserProvider>();

    final domains = careerProvider.careerDomains;
    final isBusy = userProvider.isLoading || careerProvider.isLoading;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Update your details', style: AppTheme.headlineMedium),
                const SizedBox(height: 8),
                Text(
                  'This information is stored securely in Firestore.',
                  style: AppTheme.bodyMedium,
                ),
                const SizedBox(height: 28),

                // Full Name
                TextFormField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  validator: _validateName,
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                ),
                const SizedBox(height: 16),

                // Age
                TextFormField(
                  controller: _ageController,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  validator: _validateAge,
                  decoration: const InputDecoration(
                    labelText: 'Age (16-28)',
                    prefixIcon: Icon(Icons.cake_outlined),
                  ),
                ),
                const SizedBox(height: 16),

                // Education level
                DropdownButtonFormField<String>(
                  initialValue: _educationLevel,
                  items: EducationLevels.levels
                      .map((level) =>
                          DropdownMenuItem(value: level, child: Text(level)))
                      .toList(),
                  onChanged: isBusy
                      ? null
                      : (v) => setState(() => _educationLevel = v),
                  decoration: const InputDecoration(
                    labelText: 'Education Level',
                    prefixIcon: Icon(Icons.school_outlined),
                  ),
                  validator: (v) => v == null ? 'Select education level' : null,
                ),
                const SizedBox(height: 16),

                // Interested career domain
                DropdownButtonFormField<String>(
                  initialValue: _selectedCareerDomainId,
                  items: domains
                      .map(
                        (d) => DropdownMenuItem(
                          value: d.id,
                          child: Text(d.title),
                        ),
                      )
                      .toList(),
                  onChanged: isBusy
                      ? null
                      : (v) => setState(() => _selectedCareerDomainId = v),
                  decoration: const InputDecoration(
                    labelText: 'Interested Career Domain',
                    prefixIcon: Icon(Icons.work_outline),
                  ),
                ),
                if (careerProvider.isLoading) ...[
                  const SizedBox(height: 12),
                  const LinearProgressIndicator(minHeight: 3),
                ],
                const SizedBox(height: 28),

                // Save button
                ElevatedButton(
                  onPressed: isBusy ? null : _handleSave,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: isBusy
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white),
                        )
                      : const Text('Save Changes'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
