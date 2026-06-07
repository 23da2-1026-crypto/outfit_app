import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  StreamSubscription<User?>? _authSubscription;

  User? _firebaseUser;
  AppUser? _user;

  AuthProvider() {
    _authSubscription = _authService.authStateChanges.listen((User? user) {
      _firebaseUser = user;
      if (user != null) {
        _user = AppUser(
          id: user.uid,
          name: user.displayName ?? user.email?.split('@')[0] ?? 'User',
          email: user.email ?? '',
          createdAt: DateTime.now(),
        );
      } else {
        _user = null;
      }
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  String get userId => _firebaseUser?.uid ?? '';
  String get userName => _firebaseUser?.displayName ?? _firebaseUser?.email?.split('@')[0] ?? 'User';
  String get userEmail => _firebaseUser?.email ?? '';
  bool get isLoggedIn => _firebaseUser != null;
  AppUser? get user => _user;

  Future<void> login(String email, String password) async {
    await _authService.signInWithEmail(email, password);
  }

  Future<void> register(String name, String email, String password) async {
    await _authService.signUpWithEmail(email, password, name);
  }

  // Called by register_screen.dart
  Future<void> signUp(String email, String password, String name) async {
    await _authService.signUpWithEmail(email, password, name);
  }

  // Called by edit_profile_screen.dart
  Future<void> refreshUser() async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null) {
      await currentUser.reload();
      _firebaseUser = FirebaseAuth.instance.currentUser;
      if (_firebaseUser != null) {
        _user = AppUser(
          id: _firebaseUser!.uid,
          name: _firebaseUser!.displayName ?? _firebaseUser!.email?.split('@')[0] ?? 'User',
          email: _firebaseUser!.email ?? '',
          createdAt: DateTime.now(),
        );
      }
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _authService.signOut();
  }
}
