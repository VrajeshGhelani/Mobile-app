import 'package:cloud_firestore/cloud_firestore.dart';

/// ============================================================
/// ROADMAP MODEL
/// ============================================================
/// 
/// Represents a career learning path with multiple steps.
/// Each step contains skills, resources, and certifications.
/// ============================================================

class Roadmap {
  final String id;
  final String careerDomainId;
  final String title;
  final String description;
  final int durationMonths;
  final String difficultyLevel;
  final List<RoadmapStep> steps;

  Roadmap({
    required this.id,
    required this.careerDomainId,
    required this.title,
    required this.description,
    required this.durationMonths,
    required this.difficultyLevel,
    required this.steps,
  });

  /// Create from Firestore document
  factory Roadmap.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Roadmap(
      id: doc.id,
      careerDomainId: data['careerDomainId'] ?? '',
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      durationMonths: data['durationMonths'] ?? 0,
      difficultyLevel: data['difficultyLevel'] ?? 'Beginner',
      steps: (data['steps'] as List<dynamic>?)
              ?.asMap()
              .entries
              .map((e) => RoadmapStep.fromMap(e.value as Map<String, dynamic>, e.key))
              .toList() ?? [],
    );
  }

  /// Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'careerDomainId': careerDomainId,
      'title': title,
      'description': description,
      'durationMonths': durationMonths,
      'difficultyLevel': difficultyLevel,
      'steps': steps.map((s) => s.toMap()).toList(),
    };
  }

  int get totalSteps => steps.length;
}

/// ============================================================
/// ROADMAP STEP MODEL
/// ============================================================
/// 
/// Individual step within a roadmap containing learning
/// objectives, skills, resources, and tips.
/// ============================================================

class RoadmapStep {
  final int order;
  final String title;
  final String description;
  final int durationWeeks;
  final List<String> skills;
  final List<String> resources;
  final List<String> certifications;
  final String tips;

  RoadmapStep({
    required this.order,
    required this.title,
    required this.description,
    required this.durationWeeks,
    required this.skills,
    required this.resources,
    required this.certifications,
    required this.tips,
  });

  /// Create from Map
  factory RoadmapStep.fromMap(Map<String, dynamic> map, int order) {
    return RoadmapStep(
      order: order,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      durationWeeks: map['durationWeeks'] ?? 0,
      skills: List<String>.from(map['skills'] ?? []),
      resources: List<String>.from(map['resources'] ?? []),
      certifications: List<String>.from(map['certifications'] ?? []),
      tips: map['tips'] ?? '',
    );
  }

  /// Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'order': order,
      'title': title,
      'description': description,
      'durationWeeks': durationWeeks,
      'skills': skills,
      'resources': resources,
      'certifications': certifications,
      'tips': tips,
    };
  }
}
