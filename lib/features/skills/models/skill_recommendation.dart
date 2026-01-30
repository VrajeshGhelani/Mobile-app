/// ============================================================
/// SKILL & CERTIFICATION RECOMMENDATION MODEL
/// ============================================================
///
/// Represents recommended skills and certifications for a
/// specific career domain.
///
/// Stored in Firestore under `skillRecommendations` collection,
/// keyed by [id] with [domainId] field to link to CareerDomain.
/// ============================================================
library;

class CertificationSuggestion {
  final String name;
  final String platform; // e.g. Coursera, Udemy, Google

  CertificationSuggestion({
    required this.name,
    required this.platform,
  });

  factory CertificationSuggestion.fromMap(Map<String, dynamic> map) {
    return CertificationSuggestion(
      name: map['name'] ?? '',
      platform: map['platform'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'platform': platform,
    };
  }
}

class SkillRecommendation {
  final String id;
  final String domainId;
  final List<String> skills;
  final List<CertificationSuggestion> certifications;

  SkillRecommendation({
    required this.id,
    required this.domainId,
    required this.skills,
    required this.certifications,
  });

  factory SkillRecommendation.fromFirestore(
    Map<String, dynamic> data,
    String id,
  ) {
    return SkillRecommendation(
      id: id,
      domainId: data['domainId'] ?? '',
      skills: List<String>.from(data['skills'] ?? []),
      certifications: (data['certifications'] as List<dynamic>? ?? [])
          .map((c) => CertificationSuggestion.fromMap(
                Map<String, dynamic>.from(c as Map),
              ))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'domainId': domainId,
      'skills': skills,
      'certifications': certifications.map((c) => c.toMap()).toList(),
    };
  }
}
