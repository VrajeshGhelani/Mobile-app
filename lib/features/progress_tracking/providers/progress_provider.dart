import 'package:flutter/foundation.dart';

import '../../../models/user_progress.dart';
import '../../../models/milestone.dart';
import '../../../services/firebase/firestore_service.dart';

/// ============================================================
/// PROGRESS PROVIDER
/// ============================================================
/// 
/// Manages user progress tracking state.
/// Handles step completion and milestone achievements.
/// ============================================================

class ProgressProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  UserProgress? _progress;
  List<Milestone> _earnedMilestones = [];
  bool _isLoading = false;
  String? _errorMessage;
  Milestone? _newlyEarnedMilestone;

  UserProgress? get progress => _progress;
  List<Milestone> get earnedMilestones => _earnedMilestones;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  Milestone? get newlyEarnedMilestone => _newlyEarnedMilestone;
  List<int> get completedSteps => _progress?.completedSteps ?? [];
  int get completedCount => completedSteps.length;

  double getProgressPercentage(int totalSteps) {
    if (totalSteps == 0) return 0;
    return (completedCount / totalSteps) * 100;
  }

  bool isStepCompleted(int stepIndex) => completedSteps.contains(stepIndex);

  /// Load user progress
  Future<void> loadProgress(String userId, String roadmapId, String careerDomainId) async {
    try {
      _isLoading = true;
      notifyListeners();

      _progress = await _firestoreService.getUserProgress(userId, roadmapId);
      if (_progress == null) {
        _progress = UserProgress.empty(userId, careerDomainId, roadmapId);
        await _firestoreService.setUserProgress(_progress!);
      }

      _updateEarnedMilestones();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to load progress';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Toggle step completion
  Future<bool> toggleStepCompletion(int stepIndex, int totalSteps) async {
    if (_progress == null) return false;

    try {
      _isLoading = true;
      notifyListeners();

      final currentSteps = List<int>.from(completedSteps);
      if (currentSteps.contains(stepIndex)) {
        currentSteps.remove(stepIndex);
      } else {
        currentSteps.add(stepIndex);
        currentSteps.sort();
      }

      await _firestoreService.updateCompletedSteps(
        _progress!.odudstringid,
        _progress!.roadmapId,
        currentSteps,
      );

      _progress = _progress!.copyWith(completedSteps: currentSteps, lastUpdated: DateTime.now());
      await _checkForNewMilestones(totalSteps);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to update progress';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Check for new milestones
  Future<void> _checkForNewMilestones(int totalSteps) async {
    final progressPercent = getProgressPercentage(totalSteps).round();
    final currentMilestoneIds = _progress?.earnedMilestones ?? [];

    for (final milestone in DefaultMilestones.all) {
      if (currentMilestoneIds.contains(milestone.id)) continue;

      bool earned = false;
      if (milestone.requiredSteps > 0 && completedCount >= milestone.requiredSteps) earned = true;
      if (milestone.requiredPercentage != null && progressPercent >= milestone.requiredPercentage!) earned = true;

      if (earned) {
        await _firestoreService.addEarnedMilestone(
          _progress!.odudstringid,
          _progress!.roadmapId,
          milestone.id,
        );

        final updatedMilestones = List<String>.from(currentMilestoneIds)..add(milestone.id);
        _progress = _progress!.copyWith(earnedMilestones: updatedMilestones);
        _newlyEarnedMilestone = milestone;
        notifyListeners();
        break;
      }
    }

    _updateEarnedMilestones();
  }

  void _updateEarnedMilestones() {
    if (_progress == null) {
      _earnedMilestones = [];
      return;
    }
    _earnedMilestones = DefaultMilestones.all.where((m) => _progress!.earnedMilestones.contains(m.id)).toList();
  }

  void clearNewlyEarnedMilestone() {
    _newlyEarnedMilestone = null;
    notifyListeners();
  }

  bool isMilestoneEarned(String milestoneId) => _progress?.earnedMilestones.contains(milestoneId) ?? false;

  void reset() {
    _progress = null;
    _earnedMilestones = [];
    _newlyEarnedMilestone = null;
    notifyListeners();
  }
}
