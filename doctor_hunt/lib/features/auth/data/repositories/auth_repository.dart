import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/enums/user_role.dart';
import '../../../../core/services/auth_service.dart';
import '../../../../i18n/strings.g.dart';

/// Result of a request to change the signed-in account's email address.
enum EmailChangeResult {
  /// The email was empty or already matches the current one.
  unchanged,

  /// Firebase sent a verification link before applying the change.
  verificationSent,

  /// The session is too old; the user has to sign in again first.
  requiresRecentLogin,
}

/// Authentication boundary for the feature layer.
///
/// Implementations wrap the Firebase-backed [AuthService] so that ViewModels
/// and Views never import `firebase_auth` or talk to Firestore directly.
abstract interface class AuthRepository {
  bool get isSignedIn;
  String? get currentUserId;
  String? get currentUserName;
  String? get currentUserEmail;
  String? get currentUserPhotoUrl;

  Future<UserRole?> signInWithGoogle();
  Future<UserRole?> getUserRole(String uid);
  Future<void> login({required String email, required String password});
  Future<void> loginAdmin({required String email, required String password});
  Future<void> registerPatient({
    required String name,
    required String email,
    required String password,
    required String phone,
  });
  Future<void> sendPasswordResetEmail(String email);
  Future<void> logout();

  Future<void> updateDisplayName(String name);
  Future<void> updatePhotoUrl(String url);
  Future<EmailChangeResult> changeEmail(String email);

  /// Localized, user-facing message for any error thrown by this repository.
  String messageForError(Object error);
}

/// [AuthRepository] backed by [AuthService].
class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository(this._authService);

  final AuthService _authService;

  @override
  bool get isSignedIn => _authService.currentUser != null;

  @override
  String? get currentUserId => _authService.currentUser?.uid;

  @override
  String? get currentUserName => _authService.currentUser?.displayName;

  @override
  String? get currentUserEmail => _authService.currentUser?.email;

  @override
  String? get currentUserPhotoUrl => _authService.currentUser?.photoURL;

  @override
  Future<UserRole?> signInWithGoogle() => _authService.signInWithGoogle();

  @override
  Future<UserRole?> getUserRole(String uid) => _authService.getUserRole(uid);

  @override
  Future<void> login({required String email, required String password}) async {
    await _authService.login(email: email, password: password);
  }

  @override
  Future<void> loginAdmin({
    required String email,
    required String password,
  }) async {
    await _authService.loginAdmin(email: email, password: password);
  }

  @override
  Future<void> registerPatient({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    await _authService.registerPatient(
      name: name,
      email: email,
      password: password,
      phone: phone,
    );
  }

  @override
  Future<void> sendPasswordResetEmail(String email) =>
      _authService.sendPasswordResetEmail(email);

  @override
  Future<void> logout() => _authService.logout();

  @override
  Future<void> updateDisplayName(String name) async {
    final user = _authService.currentUser;
    if (user == null || name == user.displayName) return;
    await user.updateDisplayName(name);
  }

  @override
  Future<void> updatePhotoUrl(String url) async {
    await _authService.currentUser?.updatePhotoURL(url);
  }

  @override
  Future<EmailChangeResult> changeEmail(String email) async {
    final user = _authService.currentUser;
    if (user == null || email.isEmpty || email == user.email) {
      return EmailChangeResult.unchanged;
    }

    try {
      // Firebase sends a verification link and only applies the change after
      // the user confirms it.
      await user.verifyBeforeUpdateEmail(email);
      return EmailChangeResult.verificationSent;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        return EmailChangeResult.requiresRecentLogin;
      }
      rethrow;
    }
  }

  @override
  String messageForError(Object error) {
    if (error is FirebaseAuthException) {
      return _authService.getErrorMessage(error.code);
    }
    return t.common.errorGeneric;
  }
}
