import 'package:flutter/foundation.dart';

import '../../../models/user_model.dart';
import '../../../services/firebase/firestore_service.dart';

/// ============================================================
/// USER PROVIDER
/// ============================================================
/// 
/// Manages user profile state across the app.
/// Handles profile creation and updates.
/// ============================================================

class UserProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  UserModel? _user;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isProfileComplete => _user != null && _user!.fullName.isNotEmpty;
  bool get hasSelectedCareer => _user?.selectedCareerDomainId != null;

  /// Load user profile
  Future<void> loadUser(String uid) async {
    try {
      _isLoading = true;
      notifyListeners();
      _user = await _firestoreService.getUser(uid);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to load profile';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Create user profile
  Future<bool> createProfile({
    required String uid,
    required String email,
    required String fullName,
    required int age,
    required String educationLevel,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      final newUser = UserModel(
        uid: uid,
        email: email,
        fullName: fullName,
        age: age,
        educationLevel: educationLevel,
        createdAt: DateTime.now(),
      );

      await _firestoreService.createUser(newUser);
      _user = newUser;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to create profile';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Update user profile
  Future<bool> updateProfile({
    String? fullName,
    int? age,
    String? educationLevel,
    String? selectedCareerDomainId,
  }) async {
    if (_user == null) return false;

    try {
      _isLoading = true;
      notifyListeners();

      final updates = <String, dynamic>{};
      if (fullName != null) updates['fullName'] = fullName;
      if (age != null) updates['age'] = age;
      if (educationLevel != null) updates['educationLevel'] = educationLevel;
      if (selectedCareerDomainId != null) {
        updates['selectedCareerDomainId'] = selectedCareerDomainId;
      }

      if (updates.isEmpty) {
        _isLoading = false;
        notifyListeners();
        return true;
      }

      await _firestoreService.updateUser(_user!.uid, updates);
      _user = _user!.copyWith(
        fullName: fullName,
        age: age,
        educationLevel: educationLevel,
        selectedCareerDomainId: selectedCareerDomainId,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to update profile';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Select career domain
  Future<bool> selectCareerDomain(String domainId) async {
    if (_user == null) return false;

    try {
      _isLoading = true;
      notifyListeners();

      await _firestoreService.updateSelectedCareerDomain(_user!.uid, domainId);
      _user = _user!.copyWith(selectedCareerDomainId: domainId);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to select career';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Clear user data on logout
  void clearUser() {
    _user = null;
    _errorMessage = null;
    notifyListeners();
  }
}
