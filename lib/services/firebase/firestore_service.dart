import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/user_model.dart';
import '../../models/career_domain.dart';
import '../../models/roadmap.dart';
import '../../models/user_progress.dart';
import '../../features/skills/models/skill_recommendation.dart';

/// ============================================================
/// FIRESTORE SERVICE
/// ============================================================
/// 
/// Handles all Cloud Firestore database operations.
/// Provides CRUD operations for users, careers, roadmaps, and progress.
/// ============================================================

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ==================== COLLECTION REFERENCES ====================
  
  CollectionReference<Map<String, dynamic>> get _usersCollection =>
      _firestore.collection('users');

  CollectionReference<Map<String, dynamic>> get _careerDomainsCollection =>
      _firestore.collection('careerDomains');

  CollectionReference<Map<String, dynamic>> get _roadmapsCollection =>
      _firestore.collection('roadmaps');

  CollectionReference<Map<String, dynamic>> get _progressCollection =>
      _firestore.collection('userProgress');

  CollectionReference<Map<String, dynamic>> get _skillRecommendationsCollection =>
      _firestore.collection('skillRecommendations');

  // ==================== USER OPERATIONS ====================

  /// Create user document
  Future<void> createUser(UserModel user) async {
    await _usersCollection.doc(user.uid).set(user.toMap());
  }

  /// Get user by ID
  Future<UserModel?> getUser(String uid) async {
    final doc = await _usersCollection.doc(uid).get();
    return doc.exists ? UserModel.fromFirestore(doc) : null;
  }

  /// Update user document
  Future<void> updateUser(String uid, Map<String, dynamic> data) async {
    await _usersCollection.doc(uid).update(data);
  }

  /// Update selected career domain
  Future<void> updateSelectedCareerDomain(String uid, String domainId) async {
    await _usersCollection.doc(uid).update({'selectedCareerDomainId': domainId});
  }

  // ==================== CAREER DOMAIN OPERATIONS ====================

  /// Get all career domains
  Future<List<CareerDomain>> getAllCareerDomains() async {
    final snapshot = await _careerDomainsCollection.get();
    return snapshot.docs.map((doc) => CareerDomain.fromFirestore(doc)).toList();
  }

  /// Get career domain by ID
  Future<CareerDomain?> getCareerDomain(String id) async {
    final doc = await _careerDomainsCollection.doc(id).get();
    return doc.exists ? CareerDomain.fromFirestore(doc) : null;
  }

  /// Set career domain (create/update)
  Future<void> setCareerDomain(CareerDomain domain) async {
    await _careerDomainsCollection.doc(domain.id).set(domain.toMap());
  }

  // ==================== ROADMAP OPERATIONS ====================

  /// Get roadmap by career domain ID
  Future<Roadmap?> getRoadmapByDomainId(String domainId) async {
    final snapshot = await _roadmapsCollection
        .where('careerDomainId', isEqualTo: domainId)
        .limit(1)
        .get();
    
    return snapshot.docs.isNotEmpty 
        ? Roadmap.fromFirestore(snapshot.docs.first) 
        : null;
  }

  /// Set roadmap (create/update)
  Future<void> setRoadmap(Roadmap roadmap) async {
    await _roadmapsCollection.doc(roadmap.id).set(roadmap.toMap());
  }

  // ==================== PROGRESS OPERATIONS ====================

  /// Get user progress
  Future<UserProgress?> getUserProgress(String odudstringid, String roadmapId) async {
    final docId = '${odudstringid}_$roadmapId';
    final doc = await _progressCollection.doc(docId).get();
    return doc.exists ? UserProgress.fromFirestore(doc) : null;
  }

  /// Set user progress
  Future<void> setUserProgress(UserProgress progress) async {
    final docId = '${progress.odudstringid}_${progress.roadmapId}';
    await _progressCollection.doc(docId).set(progress.toMap());
  }

  /// Update completed steps
  Future<void> updateCompletedSteps(
    String odudstringid,
    String roadmapId,
    List<int> completedSteps,
  ) async {
    final docId = '${odudstringid}_$roadmapId';
    await _progressCollection.doc(docId).update({
      'completedSteps': completedSteps,
      'lastUpdated': Timestamp.now(),
    });
  }

  /// Add earned milestone
  Future<void> addEarnedMilestone(
    String odudstringid,
    String roadmapId,
    String milestoneId,
  ) async {
    final docId = '${odudstringid}_$roadmapId';
    await _progressCollection.doc(docId).update({
      'earnedMilestones': FieldValue.arrayUnion([milestoneId]),
      'lastUpdated': Timestamp.now(),
    });
  }

  // ==================== UTILITY OPERATIONS ====================

  /// Check if data is seeded
  Future<bool> isDataSeeded() async {
    final snapshot = await _careerDomainsCollection.limit(1).get();
    return snapshot.docs.isNotEmpty;
  }

  // ==================== SKILL RECOMMENDATIONS ====================

  /// Get skills & certifications recommendation for a career domain
  Future<SkillRecommendation?> getSkillRecommendationForDomain(String domainId) async {
    final snapshot = await _skillRecommendationsCollection
        .where('domainId', isEqualTo: domainId)
        .limit(1)
        .get();

    if (snapshot.docs.isEmpty) return null;
    final doc = snapshot.docs.first;
    return SkillRecommendation.fromFirestore(doc.data(), doc.id);
  }

  /// Set skills & certifications recommendation for a career domain
  Future<void> setSkillRecommendation(SkillRecommendation recommendation) async {
    await _skillRecommendationsCollection
        .doc(recommendation.id)
        .set(recommendation.toMap());
  }
}
