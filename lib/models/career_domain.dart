import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

/// ============================================================
/// CAREER DOMAIN MODEL
/// ============================================================
/// 
/// Represents a career field/industry with metadata.
/// Links to roadmaps with detailed learning paths.
/// ============================================================

class CareerDomain {
  final String id;
  final String title;
  final String description;
  final String iconName;
  final String colorHex;
  final List<String> keySkills;
  final String salaryRange;
  final String timeToJobReady;

  CareerDomain({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
    required this.colorHex,
    required this.keySkills,
    required this.salaryRange,
    required this.timeToJobReady,
  });

  /// Create from Firestore document
  factory CareerDomain.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CareerDomain(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      iconName: data['iconName'] ?? 'work',
      colorHex: data['colorHex'] ?? '#6750A4',
      keySkills: List<String>.from(data['keySkills'] ?? []),
      salaryRange: data['salaryRange'] ?? '',
      timeToJobReady: data['timeToJobReady'] ?? '',
    );
  }

  /// Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'iconName': iconName,
      'colorHex': colorHex,
      'keySkills': keySkills,
      'salaryRange': salaryRange,
      'timeToJobReady': timeToJobReady,
    };
  }

  /// Get Material Icon
  IconData get icon {
    switch (iconName) {
      case 'computer': return Icons.computer;
      case 'analytics': return Icons.analytics;
      case 'design_services': return Icons.design_services;
      case 'category': return Icons.category;
      case 'security': return Icons.security;
      case 'cloud': return Icons.cloud_outlined;
      default: return Icons.work;
    }
  }

  /// Get Color from hex
  Color get color {
    final hex = colorHex.replaceAll('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }
}
