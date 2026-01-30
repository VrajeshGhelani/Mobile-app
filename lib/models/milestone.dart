import 'package:cloud_firestore/cloud_firestore.dart';

/// ============================================================
/// MILESTONE MODEL
/// ============================================================
/// 
/// Achievement badges earned by completing roadmap steps.
/// Provides motivation and tracks user accomplishments.
/// ============================================================

class Milestone {
  final String id;
  final String title;
  final String description;
  final String iconName;
  final String colorHex;
  final int requiredSteps;
  final int? requiredPercentage;

  Milestone({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
    required this.colorHex,
    required this.requiredSteps,
    this.requiredPercentage,
  });

  /// Create from Firestore document
  factory Milestone.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Milestone(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      iconName: data['iconName'] ?? 'emoji_events',
      colorHex: data['colorHex'] ?? '#FFD700',
      requiredSteps: data['requiredSteps'] ?? 0,
      requiredPercentage: data['requiredPercentage'],
    );
  }

  /// Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'iconName': iconName,
      'colorHex': colorHex,
      'requiredSteps': requiredSteps,
      'requiredPercentage': requiredPercentage,
    };
  }
}

/// Default milestones for the app
class DefaultMilestones {
  static List<Milestone> get all => [
    Milestone(
      id: 'first_step',
      title: 'First Step',
      description: 'Completed your first roadmap step!',
      iconName: 'star',
      colorHex: '#FFD700',
      requiredSteps: 1,
    ),
    Milestone(
      id: 'getting_started',
      title: 'Getting Started',
      description: 'Completed 3 roadmap steps!',
      iconName: 'rocket_launch',
      colorHex: '#4CAF50',
      requiredSteps: 3,
    ),
    Milestone(
      id: 'making_progress',
      title: 'Making Progress',
      description: 'Reached 25% completion!',
      iconName: 'trending_up',
      colorHex: '#2196F3',
      requiredSteps: 0,
      requiredPercentage: 25,
    ),
    Milestone(
      id: 'halfway_there',
      title: 'Halfway There',
      description: 'Reached 50% completion!',
      iconName: 'emoji_events',
      colorHex: '#FF9800',
      requiredSteps: 0,
      requiredPercentage: 50,
    ),
    Milestone(
      id: 'almost_done',
      title: 'Almost Done',
      description: 'Reached 75% completion!',
      iconName: 'military_tech',
      colorHex: '#9C27B0',
      requiredSteps: 0,
      requiredPercentage: 75,
    ),
    Milestone(
      id: 'roadmap_complete',
      title: 'Roadmap Complete',
      description: 'Completed your entire roadmap!',
      iconName: 'workspace_premium',
      colorHex: '#E91E63',
      requiredSteps: 0,
      requiredPercentage: 100,
    ),
  ];
}
