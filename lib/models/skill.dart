import 'package:cloud_firestore/cloud_firestore.dart';

/// Skill model representing a technical or soft skill.
/// 
/// Skills are associated with career domains and roadmap steps,
/// helping users understand what competencies they need to develop.
class Skill {
  /// Unique identifier for the skill
  final String id;
  
  /// Skill name (e.g., "Python Programming")
  final String name;
  
  /// Skill category (e.g., "Programming", "Soft Skills", "Tools")
  final String category;
  
  /// Detailed description of the skill
  final String description;
  
  /// Difficulty level to acquire (1-5)
  final int difficultyLevel;
  
  /// Estimated hours to learn
  final int estimatedHours;

  /// Creates a new Skill instance
  Skill({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.difficultyLevel,
    required this.estimatedHours,
  });

  /// Creates a Skill from a Firestore document snapshot
  factory Skill.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Skill(
      id: doc.id,
      name: data['name'] ?? '',
      category: data['category'] ?? '',
      description: data['description'] ?? '',
      difficultyLevel: data['difficultyLevel'] ?? 1,
      estimatedHours: data['estimatedHours'] ?? 0,
    );
  }

  /// Creates a Skill from a Map
  factory Skill.fromMap(Map<String, dynamic> map, String id) {
    return Skill(
      id: id,
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      description: map['description'] ?? '',
      difficultyLevel: map['difficultyLevel'] ?? 1,
      estimatedHours: map['estimatedHours'] ?? 0,
    );
  }

  /// Converts the Skill to a Map for Firestore storage
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'description': description,
      'difficultyLevel': difficultyLevel,
      'estimatedHours': estimatedHours,
    };
  }

  /// Gets the difficulty label
  String get difficultyLabel {
    switch (difficultyLevel) {
      case 1:
        return 'Beginner';
      case 2:
        return 'Easy';
      case 3:
        return 'Intermediate';
      case 4:
        return 'Advanced';
      case 5:
        return 'Expert';
      default:
        return 'Unknown';
    }
  }

  @override
  String toString() {
    return 'Skill(id: $id, name: $name, category: $category)';
  }
}

/// Skill categories used in the app
class SkillCategories {
  static const String programming = 'Programming';
  static const String frameworks = 'Frameworks';
  static const String tools = 'Tools';
  static const String databases = 'Databases';
  static const String softSkills = 'Soft Skills';
  static const String design = 'Design';
  static const String dataScience = 'Data Science';
  static const String security = 'Security';
  static const String cloud = 'Cloud';
  static const String devops = 'DevOps';

  static List<String> get all => [
    programming,
    frameworks,
    tools,
    databases,
    softSkills,
    design,
    dataScience,
    security,
    cloud,
    devops,
  ];
}
