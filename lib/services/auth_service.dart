import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Centralized Firebase Authentication Service.
/// Uses static methods with FirebaseAuth singleton for clean access.
class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final GoogleSignIn _googleSignIn = GoogleSignIn();

  // ── Current user ──
  static User? get currentUser => _auth.currentUser;
  static bool get isLoggedIn => _auth.currentUser != null;

  /// Stream of auth state changes — use this for reactive auth listening
  static Stream<User?> get authStateChanges => _auth.authStateChanges();

  // ══════════════════════════════════════════════════════════════════
  // ── Email / Password Sign In ──
  // ══════════════════════════════════════════════════════════════════
  static Future<UserCredential> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw _mapAuthError(e.code);
    }
  }

  // ══════════════════════════════════════════════════════════════════
  // ── Email / Password Sign Up ──
  // ══════════════════════════════════════════════════════════════════
  static Future<UserCredential> signUpWithEmail({
    required String email,
    required String password,
    required String name,
    required String phone,
    required String role,
    String? specialization,
    String? licenseId,
  }) async {
    try {
      // 1. Create user in Firebase Auth
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // 2. Update display name
      await credential.user?.updateDisplayName(name);

      // 3. Reload user to get updated profile
      await credential.user?.reload();

      return credential;
    } on FirebaseAuthException catch (e) {
      throw _mapAuthError(e.code);
    }
  }

  // ══════════════════════════════════════════════════════════════════
  // ── Google Sign In ──
  // ══════════════════════════════════════════════════════════════════
  static Future<UserCredential> signInWithGoogle() async {
    try {
      // 1. Try silent sign-in first (auto-picks default account)
      GoogleSignInAccount? googleUser = await _googleSignIn.signInSilently();

      // 2. If no saved account, show the picker
      googleUser ??= await _googleSignIn.signIn();

      if (googleUser == null) {
        throw 'Google Sign-In was cancelled';
      }

      // 3. Get auth details from Google
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // 4. Create Firebase credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // 5. Sign in to Firebase with Google credential
      return await _auth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw _mapAuthError(e.code);
    }
  }

  // ══════════════════════════════════════════════════════════════════
  // ── Forgot Password ──
  // ══════════════════════════════════════════════════════════════════
  static Future<void> sendPasswordReset(String email) async {
    // Trim and lowercase to avoid whitespace/case issues
    final cleanEmail = email.trim().toLowerCase();

    debugPrint('[AuthService] Sending password reset to: $cleanEmail');

    try {
      await _auth.sendPasswordResetEmail(email: cleanEmail);
      debugPrint('[AuthService] Password reset email sent successfully to $cleanEmail');
    } on FirebaseAuthException catch (e) {
      debugPrint('[AuthService] Password reset error: ${e.code} - ${e.message}');
      throw _mapAuthError(e.code);
    } catch (e) {
      debugPrint('[AuthService] Unexpected error: $e');
      throw 'An unexpected error occurred. Please try again.';
    }
  }

  // ══════════════════════════════════════════════════════════════════
  // ── Sign Out ──
  // ══════════════════════════════════════════════════════════════════
  static Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }

  // ══════════════════════════════════════════════════════════════════
  // ── Profile helpers (local state for now) ──
  // ══════════════════════════════════════════════════════════════════
  static bool _profileComplete = false;

  static Future<bool> isProfileComplete() async {
    return _profileComplete;
  }

  static Future<void> markProfileComplete({
    String? height,
    String? weight,
    String? bloodType,
    String? gender,
  }) async {
    _profileComplete = true;
  }

  static Future<Map<String, dynamic>?> getUserProfile() async {
    final user = currentUser;
    if (user == null) return null;
    return {
      'name': user.displayName ?? '',
      'email': user.email ?? '',
      'uid': user.uid,
    };
  }

  // ══════════════════════════════════════════════════════════════════
  // ── Error Mapper — Convert Firebase error codes to friendly text ──
  // ══════════════════════════════════════════════════════════════════
  static String _mapAuthError(String code) {
    switch (code) {
      // Sign-in errors
      case 'user-not-found':
      case 'email-not-found':
        return 'No account found with this email. Please check and try again.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'invalid-credential':
        return 'Invalid email or password. Please check and try again.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'user-disabled':
        return 'This account has been disabled. Contact support.';
      case 'too-many-requests':
        return 'Too many failed attempts. Please try again later.';

      // Sign-up errors
      case 'email-already-in-use':
        return 'An account already exists with this email. Try signing in.';
      case 'weak-password':
        return 'Password is too weak. Use at least 6 characters.';
      case 'operation-not-allowed':
        return 'Email/password sign-in is not enabled. Contact support.';

      // Network errors
      case 'network-request-failed':
        return 'Network error. Please check your internet connection.';

      default:
        return 'Authentication failed. Please try again. ($code)';
    }
  }
}
