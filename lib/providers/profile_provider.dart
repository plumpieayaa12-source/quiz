import 'package:flutter/material.dart';
import 'package:medic_reminder/core/models/user_model.dart';
import 'package:medic_reminder/repositories/user_repository.dart';

class ProfileProvider extends ChangeNotifier {
  final UserRepository _userRepo = UserRepository();
  UserModel? _user;

  UserModel? get user => _user;

  Future<void> loadUser(int userId) async {
    _user = await _userRepo.getUserById(userId);
    notifyListeners();
  }

  Future<void> updateUser(int? userId) async {
    if (userId == null) {
      _user = null;
      notifyListeners();
      return;
    }

    _user = await _userRepo.getUserById(userId);
    notifyListeners();
  }
}
