import 'package:cloud_firestore/cloud_firestore.dart';

/// ============================================================
/// USER PROGRESS MODEL
/// ============================================================
/// 
/// Tracks user's progress on their selected career roadmap.
/// Stores completed steps and earned milestones.
/// ============================================================

class UserProgress {
  final String odudstringid;
  final String careerDomainId;
  final String roadmapId;
  final List<int> completedSteps;
  final List<String> earnedMilestones;
  final DateTime lastUpdated;
  final Map<int, String> stepNotes;

  UserProgress({
    required this.odudstringid,
    required this.careerDomainId,
    required this.roadmapId,
    required this.completedSteps,
    required this.earnedMilestones,
    required this.lastUpdated,
    this.stepNotes = const {},
  });

  /// Create from Firestore document
  factory UserProgress.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserProgress(
      odudstringid: doc.id,
      careerDomainId: data['careerDomainId'] ?? '',
      roadmapId: data['roadmapId'] ?? '',
      completedSteps: List<int>.from(data['completedSteps'] ?? []),
      earnedMilestones: List<String>.from(data['earnedMilestones'] ?? []),
      lastUpdated: (data['lastUpdated'] as Timestamp?)?.toDate() ?? DateTime.now(),
      stepNotes: Map<int, String>.from(
        (data['stepNotes'] as Map<String, dynamic>?)?.map(
          (k, v) => MapEntry(int.parse(k), v as String),
        ) ?? {},
      ),
    );
  }

  /// Create empty progress for new user
  factory UserProgress.empty(String odudstringid, String careerDomainId, String roadmapId) {
    return UserProgress(
      odudstringid: odudstringid,
      careerDomainId: careerDomainId,
      roadmapId: roadmapId,
      completedSteps: [],
      earnedMilestones: [],
      lastUpdated: DateTime.now(),
      stepNotes: {},
    );
  }

  /// Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'careerDomainId': careerDomainId,
      'roadmapId': roadmapId,
      'completedSteps': completedSteps,
      'earnedMilestones': earnedMilestones,
      'lastUpdated': Timestamp.fromDate(lastUpdated),
      'stepNotes': stepNotes.map((k, v) => MapEntry(k.toString(), v)),
    };
  }

  /// Calculate progress percentage
  double calculateProgress(int totalSteps) {
    if (totalSteps == 0) return 0;
    return (completedSteps.length / totalSteps) * 100;
  }

  /// Check if step is completed
  bool isStepCompleted(int stepIndex) {
    return completedSteps.contains(stepIndex);
  }

  /// Create copy with updated fields
  UserProgress copyWith({
    String? odudstringid,
    String? careerDomainId,
    String? roadmapId,
    List<int>? completedSteps,
    List<String>? earnedMilestones,
    DateTime? lastUpdated,
    Map<int, String>? stepNotes,
  }) {
    return UserProgress(
      odudstringid: odudstringid ?? this.odudstringid,
      careerDomainId: careerDomainId ?? this.careerDomainId,
      roadmapId: roadmapId ?? this.roadmapId,
      completedSteps: completedSteps ?? this.completedSteps,
      earnedMilestones: earnedMilestones ?? this.earnedMilestones,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      stepNotes: stepNotes ?? this.stepNotes,
    );
  }
}
