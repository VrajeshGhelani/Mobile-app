import 'package:flutter/material.dart';

// Authentication screens
import '../../features/authentication/screens/splash_screen.dart';
import '../../features/authentication/screens/login_screen.dart';
import '../../features/authentication/screens/register_screen.dart';

// Profile screens
import '../../features/profile/screens/profile_setup_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/profile/screens/profile_edit_screen.dart';

// Domain selection screens
import '../../features/domain_selection/screens/career_selection_screen.dart';

// Roadmap screens
import '../../features/roadmap/screens/roadmap_detail_screen.dart';

// Progress tracking screens
import '../../features/progress_tracking/screens/progress_screen.dart';

// Skills & certifications
import '../../features/skills/screens/skills_recommendation_screen.dart';
// Home screen
import '../../features/home/screens/home_screen.dart';

/// ============================================================
/// APP ROUTES
/// ============================================================
/// 
/// Centralized route management for the application.
/// All named routes are defined here for easy navigation.
/// ============================================================

class AppRoutes {
  // Private constructor - prevent instantiation
  AppRoutes._();

  // ==================== ROUTE NAMES ====================
  
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String profileSetup = '/profile-setup';
  static const String home = '/home';
  static const String careerSelection = '/career-selection';
  static const String roadmapDetail = '/roadmap-detail';
  static const String progress = '/progress';
  static const String profile = '/profile';
  static const String profileEdit = '/profile-edit';
  static const String skillsRecommendations = '/skills-recommendations';

  // ==================== ROUTE MAP ====================
  
  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
    register: (context) => const RegisterScreen(),
    profileSetup: (context) => const ProfileSetupScreen(),
    home: (context) => const HomeScreen(),
    careerSelection: (context) => const CareerSelectionScreen(),
    roadmapDetail: (context) => const RoadmapDetailScreen(),
    progress: (context) => const ProgressScreen(),
    profile: (context) => const ProfileScreen(),
    profileEdit: (context) => const ProfileEditScreen(),
    skillsRecommendations: (context) => const SkillsRecommendationScreen(),
  };

  // ==================== NAVIGATION HELPERS ====================
  
  /// Navigate and clear entire stack
  static void navigateAndClearStack(BuildContext context, String routeName) {
    Navigator.of(context).pushNamedAndRemoveUntil(routeName, (route) => false);
  }
  
  /// Navigate to a route
  static void navigateTo(BuildContext context, String routeName, {Object? arguments}) {
    Navigator.of(context).pushNamed(routeName, arguments: arguments);
  }
  
  /// Go back
  static void goBack(BuildContext context) {
    Navigator.of(context).pop();
  }
  
  /// Navigate and replace current route
  static void navigateAndReplace(BuildContext context, String routeName) {
    Navigator.of(context).pushReplacementNamed(routeName);
  }
}
