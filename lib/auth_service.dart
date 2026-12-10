import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Your WEB client ID (type "Web application")
  static const String _webClientId =
      "802130344969-ie59bakpccmc44sn6cv0ar83dg4ukrc9.apps.googleusercontent.com";

  static bool _initialized = false;

  String lastError = '';

  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // ---------- Email / password ----------

  Future<UserCredential?> signInWithEmail(String email, String password) async {
    try {
      lastError = '';
      return await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      lastError = e.message ?? e.code;
      return null;
    }
  }

  Future<UserCredential?> registerWithEmail(
      String name, String email, String password) async {
    try {
      lastError = '';
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      await cred.user?.updateDisplayName(name.trim());
      await _saveUser(cred.user, name: name.trim(), provider: 'email');
      return cred;
    } on FirebaseAuthException catch (e) {
      lastError = e.message ?? e.code;
      return null;
    }
  }

  // ---------- Google ----------

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    await GoogleSignIn.instance.initialize(serverClientId: _webClientId);
    _initialized = true;
  }

  Future<UserCredential?> signInWithGoogle() async {
    try {
      lastError = '';
      await _ensureInitialized();

      final account = await GoogleSignIn.instance.authenticate();
      final idToken = account.authentication.idToken;
      if (idToken == null) {
        lastError = 'idToken is null (check Web client ID)';
        return null;
      }

      final credential = GoogleAuthProvider.credential(idToken: idToken);
      final result = await _auth.signInWithCredential(credential);

      // Same Firestore 'users' collection as email sign up
      await _saveUser(result.user, provider: 'google');
      return result;
    } on GoogleSignInException catch (e) {
      lastError = 'Google: ${e.code} / ${e.description}';
    } on FirebaseAuthException catch (e) {
      lastError = 'Firebase: ${e.code} / ${e.message}';
    } catch (e) {
      lastError = 'Error: $e';
    }
    debugPrint('AUTH: $lastError');
    return null;
  }

  // ---------- Firestore user document ----------

  Future<void> _saveUser(User? user,
      {String? name, required String provider}) async {
    if (user == null) return;
    await _db.collection('users').doc(user.uid).set({
      'uid': user.uid,
      'name': name ?? user.displayName ?? '',
      'email': user.email ?? '',
      'photoUrl': user.photoURL ?? '',
      'provider': provider,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> signOut() async {
    try {
      await GoogleSignIn.instance.signOut();
    } catch (_) {}
    await _auth.signOut();
  }
}