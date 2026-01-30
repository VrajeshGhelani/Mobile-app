import 'package:cloud_firestore/cloud_firestore.dart';

/// ============================================================
/// USER MODEL
/// ============================================================
/// 
/// Represents a registered user in the CareerCoach app.
/// Contains personal info, education details, and career selection.
/// ============================================================

class UserModel {
  final String uid;
  final String email;
  final String fullName;
  final int age;
  final String educationLevel;
  final String? selectedCareerDomainId;
  final DateTime createdAt;
  final String? photoUrl;

  UserModel({
    required this.uid,
    required this.email,
    required this.fullName,
    required this.age,
    required this.educationLevel,
    this.selectedCareerDomainId,
    required this.createdAt,
    this.photoUrl,
  });

  /// Create from Firestore document
  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      email: data['email'] ?? '',
      fullName: data['fullName'] ?? '',
      age: data['age'] ?? 0,
      educationLevel: data['educationLevel'] ?? '',
      selectedCareerDomainId: data['selectedCareerDomainId'],
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      photoUrl: data['photoUrl'],
    );
  }

  /// Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'fullName': fullName,
      'age': age,
      'educationLevel': educationLevel,
      'selectedCareerDomainId': selectedCareerDomainId,
      'createdAt': Timestamp.fromDate(createdAt),
      'photoUrl': photoUrl,
    };
  }

  /// Create copy with updated fields
  UserModel copyWith({
    String? uid,
    String? email,
    String? fullName,
    int? age,
    String? educationLevel,
    String? selectedCareerDomainId,
    DateTime? createdAt,
    String? photoUrl,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      age: age ?? this.age,
      educationLevel: educationLevel ?? this.educationLevel,
      selectedCareerDomainId: selectedCareerDomainId ?? this.selectedCareerDomainId,
      createdAt: createdAt ?? this.createdAt,
      photoUrl: photoUrl ?? this.photoUrl,
    );
  }
}

/// Available education levels
class EducationLevels {
  static const List<String> levels = [
    'High School',
    'High School Graduate',
    'Associate Degree',
    'Bachelor\'s Degree',
    'Master\'s Degree',
    'PhD',
    'Other',
  ];
}
