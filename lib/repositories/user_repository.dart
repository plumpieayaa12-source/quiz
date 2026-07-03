import 'package:medic_reminder/core/database/database_helper.dart';
import 'package:medic_reminder/core/models/user_model.dart';

class UserRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<int> insertUser(UserModel user) =>
      _dbHelper.insert('users', user.toMap());

  Future<UserModel?> getUserByEmail(String email) async {
    final result = await _dbHelper.queryWhere('users',
        where: 'email = ?', whereArgs: [email]);
    if (result.isEmpty) return null;
    return UserModel.fromMap(result.first);
  }

  Future<UserModel?> getUserById(int id) async {
    final result = await _dbHelper.queryWhere('users',
        where: 'id = ?', whereArgs: [id]);
    if (result.isEmpty) return null;
    return UserModel.fromMap(result.first);
  }
}
