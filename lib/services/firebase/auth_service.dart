import 'package:firebase_auth/firebase_auth.dart';

/// ============================================================
/// AUTHENTICATION SERVICE
/// ============================================================
/// 
/// Handles all Firebase Authentication operations using Firebase Auth.
/// 
/// Features:
/// - User registration with email/password
/// - User login with email/password
/// - Password reset via email
/// - Sign out
/// - Comprehensive error handling
/// ============================================================

class AuthService {
  // Firebase Auth instance
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // ==================== GETTERS ====================

  /// Get current authenticated user (null if not logged in)
  User? get currentUser => _auth.currentUser;

  /// Stream of authentication state changes
  /// Emits User object when logged in, null when logged out
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Check if a user is currently logged in
  bool get isLoggedIn => currentUser != null;

  /// Get current user's UID
  String? get currentUserId => currentUser?.uid;

  /// Get current user's email
  String? get currentUserEmail => currentUser?.email;

  // ==================== REGISTRATION ====================

  /// Register a new user with email and password
  /// 
  /// Parameters:
  /// - [email]: User's email address
  /// - [password]: Password (minimum 6 characters)
  /// 
  /// Returns: [UserCredential] on success
  /// Throws: User-friendly error message on failure
  Future<UserCredential> registerWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return credential;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw 'Registration failed. Please try again.';
    }
  }

  // ==================== LOGIN ====================

  /// Sign in an existing user with email and password
  /// 
  /// Parameters:
  /// - [email]: User's registered email address
  /// - [password]: User's password
  /// 
  /// Returns: [UserCredential] on success
  /// Throws: User-friendly error message on failure
  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return credential;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw 'Login failed. Please try again.';
    }
  }

  // ==================== PASSWORD RESET ====================

  /// Send a password reset email to the specified address
  /// 
  /// Parameters:
  /// - [email]: Email address to send reset link to
  /// 
  /// Throws: User-friendly error message on failure
  Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw 'Failed to send reset email. Please try again.';
    }
  }

  // ==================== SIGN OUT ====================

  /// Sign out the current user
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      throw 'Failed to sign out. Please try again.';
    }
  }

  // ==================== ERROR HANDLING ====================

  /// Converts Firebase Auth exceptions to user-friendly messages
  /// 
  /// Handles common error codes:
  /// - email-already-in-use: Email is registered
  /// - invalid-email: Invalid email format
  /// - weak-password: Password too short
  /// - user-not-found: No account with email
  /// - wrong-password: Incorrect password
  /// - invalid-credential: Invalid login credentials
  /// - too-many-requests: Rate limited
  /// - user-disabled: Account disabled
  /// - operation-not-allowed: Auth method not enabled
  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      // Registration errors
      case 'email-already-in-use':
        return 'This email is already registered. Please sign in instead.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'weak-password':
        return 'Password is too weak. Use at least 6 characters.';
      case 'operation-not-allowed':
        return 'Email/password accounts are not enabled.';
      
      // Login errors
      case 'user-not-found':
        return 'No account found with this email. Please register first.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'invalid-credential':
        return 'Invalid email or password. Please check and try again.';
      case 'user-disabled':
        return 'This account has been disabled. Contact support.';
      
      // Rate limiting
      case 'too-many-requests':
        return 'Too many failed attempts. Please try again later.';
      
      // Network errors
      case 'network-request-failed':
        return 'Network error. Please check your connection.';
      
      // Default
      default:
        return e.message ?? 'An authentication error occurred.';
    }
  }
}
