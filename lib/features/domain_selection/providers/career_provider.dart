import 'package:flutter/foundation.dart';

import '../../../models/career_domain.dart';
import '../../../models/roadmap.dart';
import '../../../services/firebase/firestore_service.dart';
import '../../../services/firebase/seed_service.dart';

/// ============================================================
/// CAREER PROVIDER
/// ============================================================
/// 
/// Manages career domains and roadmaps state.
/// Handles loading and selecting career paths.
/// ============================================================

class CareerProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  final SeedService _seedService = SeedService();

  List<CareerDomain> _careerDomains = [];
  CareerDomain? _selectedDomain;
  Roadmap? _currentRoadmap;
  bool _isLoading = false;
  bool _isInitialized = false;
  String? _errorMessage;

  List<CareerDomain> get careerDomains => _careerDomains;
  CareerDomain? get selectedDomain => _selectedDomain;
  Roadmap? get currentRoadmap => _currentRoadmap;
  bool get isLoading => _isLoading;
  bool get isInitialized => _isInitialized;
  String? get errorMessage => _errorMessage;
  int get totalSteps => _currentRoadmap?.steps.length ?? 0;

  /// Initialize career data
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      _isLoading = true;
      notifyListeners();

      // Seed data if needed
      final isSeeded = await _firestoreService.isDataSeeded();
      if (!isSeeded) {
        await _seedService.seedAllData();
      }

      // Load career domains
      _careerDomains = await _firestoreService.getAllCareerDomains();
      _isInitialized = true;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to initialize';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Get career domain by ID
  CareerDomain? getCareerDomainById(String id) {
    try {
      return _careerDomains.firstWhere((d) => d.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Select career domain and load roadmap
  Future<void> selectCareerDomain(String domainId) async {
    try {
      _isLoading = true;
      notifyListeners();

      _selectedDomain = getCareerDomainById(domainId);
      if (_selectedDomain != null) {
        _currentRoadmap = await _firestoreService.getRoadmapByDomainId(domainId);
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to select career';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Reset provider state
  void reset() {
    _selectedDomain = null;
    _currentRoadmap = null;
    notifyListeners();
  }
}
