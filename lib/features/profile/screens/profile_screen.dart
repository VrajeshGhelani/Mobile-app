import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../authentication/providers/auth_provider.dart';
import '../../domain_selection/providers/career_provider.dart';
import '../../progress_tracking/providers/progress_provider.dart';
import '../providers/user_provider.dart';

/// ============================================================
/// PROFILE SCREEN
/// ============================================================
///
/// User profile viewing and management screen.
///
/// Features:
/// - Display user profile information
/// - Show selected career path
/// - Logout functionality with confirmation
/// - Clear all user data on logout
/// - Redirect to login screen after logout
/// ============================================================

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Edit profile',
            onPressed: () =>
                AppRoutes.navigateTo(context, AppRoutes.profileEdit),
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
      body: Consumer2<UserProvider, CareerProvider>(
        builder: (context, userProvider, careerProvider, _) {
          final user = userProvider.user;

          // Show loading if user data not loaded
          if (user == null) {
            return const Center(child: CircularProgressIndicator());
          }

          // Get selected career if any
          final career = user.selectedCareerDomainId != null
              ? careerProvider.getCareerDomainById(user.selectedCareerDomainId!)
              : null;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                // ========== AVATAR ==========
                CircleAvatar(
                  radius: 60,
                  backgroundColor: AppTheme.primaryColor.withAlpha(26),
                  child: Text(
                    user.fullName.isNotEmpty
                        ? user.fullName[0].toUpperCase()
                        : '?',
                    style: AppTheme.headlineLarge.copyWith(
                      color: AppTheme.primaryColor,
                      fontSize: 48,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // ========== USER NAME & EMAIL ==========
                Text(
                  user.fullName,
                  style: AppTheme.headlineMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  user.email,
                  style: AppTheme.bodyMedium,
                ),
                const SizedBox(height: 32),

                // ========== INFO CARDS ==========
                _buildInfoCard(
                  Icons.cake_outlined,
                  'Age',
                  '${user.age} years old',
                ),
                const SizedBox(height: 12),
                _buildInfoCard(
                  Icons.school_outlined,
                  'Education',
                  user.educationLevel,
                ),
                const SizedBox(height: 12),
                _buildInfoCard(
                  Icons.work_outline,
                  'Career Path',
                  career?.title ?? 'Not selected',
                ),
                const SizedBox(height: 12),
                _buildInfoCard(
                  Icons.calendar_today_outlined,
                  'Member Since',
                  _formatDate(user.createdAt),
                ),
                const SizedBox(height: 40),

                // ========== LOGOUT BUTTON ==========
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _showLogoutDialog(context),
                    icon: const Icon(Icons.logout, color: AppTheme.errorColor),
                    label: const Text(
                      'Logout',
                      style: TextStyle(
                        color: AppTheme.errorColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                          color: AppTheme.errorColor, width: 1.5),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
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

  /// Builds an info card with icon, title, and value
  Widget _buildInfoCard(IconData icon, String title, String value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Icon container
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withAlpha(26),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppTheme.primaryColor),
            ),
            const SizedBox(width: 16),
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: AppTheme.bodyLarge.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Formats date for display
  String _formatDate(DateTime date) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  /// Shows logout confirmation dialog
  ///
  /// On confirm:
  /// 1. Clears all provider data (user, career, progress)
  /// 2. Signs out from Firebase Auth
  /// 3. Redirects to login screen
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.logout, color: AppTheme.errorColor),
            SizedBox(width: 8),
            Text('Logout'),
          ],
        ),
        content: const Text(
          'Are you sure you want to logout? You will need to sign in again to access your account.',
        ),
        actions: [
          // Cancel button
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          // Logout button
          ElevatedButton(
            onPressed: () async {
              // Close dialog
              Navigator.pop(dialogContext);

              // Clear all provider data
              context.read<UserProvider>().clearUser();
              context.read<CareerProvider>().reset();
              context.read<ProgressProvider>().reset();

              // Sign out from Firebase
              await context.read<AuthProvider>().signOut();

              // Redirect to login screen
              if (context.mounted) {
                AppRoutes.navigateAndClearStack(context, AppRoutes.login);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
