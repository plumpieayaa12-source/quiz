import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:medic_reminder/core/models/user_model.dart';
import 'package:medic_reminder/repositories/user_repository.dart';
import 'package:uuid/uuid.dart';

class AuthProvider extends ChangeNotifier {
  final UserRepository _userRepo = UserRepository();
  UserModel? _currentUser;
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  int? get currentUserId => _currentUser?.id;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;

  Future<void> autoLogin() async {
    final prefs = await SharedPreferences.getInstance();
    final storedUserId = prefs.getInt('userId');
    if (storedUserId != null) {
      final user = await _userRepo.getUserById(storedUserId);
      if (user != null) {
        _currentUser = user;
        notifyListeners();
      }
    }
  }

  Future<String?> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    final user = await _userRepo.getUserByEmail(email);
    if (user == null) {
      _isLoading = false;
      notifyListeners();
      return 'User not found';
    }
    if (user.password != password) {
      _isLoading = false;
      notifyListeners();
      return 'Incorrect password';
    }
    _currentUser = user;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('userId', user.id!);
    _isLoading = false;
    notifyListeners();
    return null; // no error
  }

  Future<String?> register(
      {required String fullname,
      required String email,
      required String password}) async {
    _isLoading = true;
    notifyListeners();

    final existing = await _userRepo.getUserByEmail(email);
    if (existing != null) {
      _isLoading = false;
      notifyListeners();
      return 'Email already in use';
    }

    final now = DateTime.now().toIso8601String();
    final user = UserModel(
      fullname: fullname,
      email: email,
      password: password,
      createdAt: now,
    );

    final id = await _userRepo.insertUser(user);
    final savedUser = await _userRepo.getUserById(id);
    _currentUser = savedUser;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('userId', id);
    _isLoading = false;
    notifyListeners();
    return null;
  }

  Future<void> logout() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('userId');
    notifyListeners();
  }
}
