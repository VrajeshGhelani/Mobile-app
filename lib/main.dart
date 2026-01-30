import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

// Core configuration
import 'core/theme/app_theme.dart';
import 'core/routes/app_routes.dart';

// Feature providers
import 'features/authentication/providers/auth_provider.dart';
import 'features/profile/providers/user_provider.dart';
import 'features/domain_selection/providers/career_provider.dart';
import 'features/progress_tracking/providers/progress_provider.dart';
import 'features/skills/providers/skills_provider.dart';

// Entry screen
import 'features/authentication/screens/splash_screen.dart';

/// ============================================================
/// CAREERCOACH - Career Roadmap & Guidance App
/// ============================================================
/// 
/// A mobile application for students and fresh graduates (16-28)
/// to plan their career paths with personalized roadmaps,
/// skill suggestions, and progress tracking.
/// 
/// Architecture: Feature-based Clean Architecture
/// State Management: Provider
/// Backend: Firebase (Auth + Firestore)
/// ============================================================

void main() async {
  // Ensure Flutter bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await Firebase.initializeApp();
  
  // Run the app
  runApp(const CareerCoachApp());
}

/// Root widget of the CareerCoach application.
class CareerCoachApp extends StatelessWidget {
  const CareerCoachApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      // Register all providers for state management
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => CareerProvider()),
        ChangeNotifierProvider(create: (_) => ProgressProvider()),
        ChangeNotifierProvider(create: (_) => SkillsProvider()),
      ],
      child: MaterialApp(
        title: 'CareerCoach',
        debugShowCheckedModeBanner: false,
        
        // Apply custom Material 3 theme
        theme: AppTheme.lightTheme,
        
        // Named routes for navigation
        routes: AppRoutes.routes,
        
        // Start with splash screen
        home: const SplashScreen(),
      ),
    );
  }
}
