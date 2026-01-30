/// ============================================================
/// SKILL MODEL
/// ============================================================
///
/// Represents a technical or soft skill.
/// Used in roadmap steps and career domain descriptions.
/// ============================================================
library;

class Skill {
  final String id;
  final String name;
  final String category;
  final String description;
  final int difficultyLevel;
  final int estimatedHours;

  Skill({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.difficultyLevel,
    required this.estimatedHours,
  });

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

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'description': description,
      'difficultyLevel': difficultyLevel,
      'estimatedHours': estimatedHours,
    };
  }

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
}

/// Skill categories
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
