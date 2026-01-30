import 'package:flutter/foundation.dart';

import '../../../services/firebase/firestore_service.dart';
import '../models/skill_recommendation.dart';

/// ============================================================
/// SKILLS PROVIDER
/// ============================================================
///
/// Loads skills & certification recommendations for a
/// specific career domain from Firestore.
/// ============================================================

class SkillsProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  SkillRecommendation? _current;
  bool _isLoading = false;
  String? _errorMessage;

  SkillRecommendation? get current => _current;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Load recommendations for a given career domain.
  Future<void> loadForDomain(String domainId) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      _current =
          await _firestoreService.getSkillRecommendationForDomain(domainId);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to load skills & certifications';
      _isLoading = false;
      notifyListeners();
    }
  }

  void clear() {
    _current = null;
    _errorMessage = null;
    notifyListeners();
  }
}

