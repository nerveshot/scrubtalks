import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import '../models/user_model.dart';


/// Service managing user authentication state for ScrubTalks.
class AuthService extends ChangeNotifier {
  FirebaseAuth? get _authInstance {
    try {
      return Firebase.apps.isNotEmpty ? FirebaseAuth.instance : null;
    } catch (_) {
      return null;
    }
  }

  FirebaseFirestore? get _dbInstance {
    try {
      return Firebase.apps.isNotEmpty ? FirebaseFirestore.instance : null;
    } catch (_) {
      return null;
    }
  }

  UserModel? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get currentUser => _currentUser;
  bool get isAuthenticated =>
      _currentUser != null || (_authInstance?.currentUser != null);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  AuthService() {
    _initAuthListener();
  }

  void _initAuthListener() {
    try {
      final auth = _authInstance;
      if (auth != null) {
        auth.authStateChanges().listen((User? firebaseUser) async {
          if (firebaseUser != null) {
            final db = _dbInstance;
            if (db != null) {
              try {
                final doc = await db.collection('users').doc(firebaseUser.uid).get();
                if (doc.exists) {
                  _currentUser = UserModel.fromFirestore(doc);
                } else {
                  _currentUser = UserModel(
                    uid: firebaseUser.uid,
                    email: firebaseUser.email ?? '',
                    displayName: firebaseUser.displayName ?? 'Dr. Verified',
                    role: 'CRMI Intern',
                    createdAt: DateTime.now(),
                  );
                }
              } catch (_) {
                _currentUser = UserModel(
                  uid: firebaseUser.uid,
                  email: firebaseUser.email ?? '',
                  displayName: firebaseUser.displayName ?? 'Dr. Verified',
                  role: 'CRMI Intern',
                );
              }
            }
          } else {
            _currentUser = null;
          }
          notifyListeners();
        });
      } else {
        _currentUser = const UserModel(
          uid: 'demo_user_1',
          email: 'doctor@scrubtalks.com',
          displayName: 'Dr. Arjun Verma',
          role: 'CRMI Intern',
          college: 'Grant Medical College, Mumbai',
        );
      }
    } catch (_) {
      _currentUser = const UserModel(
        uid: 'demo_user_1',
        email: 'doctor@scrubtalks.com',
        displayName: 'Dr. Arjun Verma',
        role: 'CRMI Intern',
        college: 'Grant Medical College, Mumbai',
      );
    }
  }


  Future<bool> signInWithEmail(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final auth = _authInstance;
      final db = _dbInstance;
      if (auth == null) throw Exception('Firebase not initialized');

      final cred = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (cred.user != null) {
        if (db != null) {
          final doc = await db.collection('users').doc(cred.user!.uid).get();
          if (doc.exists) {
            _currentUser = UserModel.fromFirestore(doc);
          } else {
            _currentUser = UserModel(
              uid: cred.user!.uid,
              email: email,
              displayName: 'Dr. ${email.split('@').first}',
              role: 'CRMI Intern',
            );
          }
        }
      }
      _isLoading = false;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message ?? 'Authentication failed.';
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      // Fallback mode if Firebase options are not configured yet
      _currentUser = UserModel(
        uid: 'user_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
        displayName: 'Dr. ${email.split('@').first}',
        role: 'CRMI Intern',
      );
      _isLoading = false;
      notifyListeners();
      return true;
    }
  }

  Future<bool> signUpWithEmail({
    required String email,
    required String password,
    required String name,
    required String role,
    String? college,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final formattedName = name.startsWith('Dr.') ? name : 'Dr. $name';

    try {
      final auth = _authInstance;
      final db = _dbInstance;
      if (auth == null) throw Exception('Firebase not initialized');

      final cred = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (cred.user != null) {
        await cred.user!.updateDisplayName(formattedName);

        final newUser = UserModel(
          uid: cred.user!.uid,
          email: email,
          displayName: formattedName,
          role: role,
          college: college,
          createdAt: DateTime.now(),
        );

        if (db != null) {
          try {
            await db.collection('users').doc(cred.user!.uid).set(newUser.toMap());
          } catch (_) {}
        }

        _currentUser = newUser;
      }
      _isLoading = false;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message ?? 'Sign up failed.';
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      // Fallback mode if Firebase options are not configured yet
      _currentUser = UserModel(
        uid: 'user_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
        displayName: formattedName,
        role: role,
        college: college,
        createdAt: DateTime.now(),
      );
      _isLoading = false;
      notifyListeners();
      return true;
    }
  }

  Future<bool> signInWithGoogle() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final auth = _authInstance;
      final db = _dbInstance;
      if (auth == null) throw Exception('Firebase not initialized');

      final GoogleAuthProvider googleProvider = GoogleAuthProvider();
      final cred = await auth.signInWithPopup(googleProvider);

      if (cred.user != null) {
        if (db != null) {
          final doc = await db.collection('users').doc(cred.user!.uid).get();
          if (doc.exists) {
            _currentUser = UserModel.fromFirestore(doc);
          } else {
            final newUser = UserModel(
              uid: cred.user!.uid,
              email: cred.user!.email ?? '',
              displayName: cred.user!.displayName ?? 'Dr. Google User',
              role: 'Resident Doctor',
              createdAt: DateTime.now(),
            );
            try {
              await db.collection('users').doc(cred.user!.uid).set(newUser.toMap());
            } catch (_) {}
            _currentUser = newUser;
          }
        }
      }
      _isLoading = false;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message ?? 'Google Sign-In failed.';
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (_) {
      _currentUser = const UserModel(
        uid: 'google_user_99',
        email: 'dr.sharma@gmail.com',
        displayName: 'Dr. Priya Sharma',
        role: 'Resident Doctor',
        college: 'AIIMS New Delhi',
      );
      _isLoading = false;
      notifyListeners();
      return true;
    }
  }

  Future<void> signOut() async {
    try {
      await _authInstance?.signOut();
    } catch (_) {}
    _currentUser = null;
    notifyListeners();
  }

}

