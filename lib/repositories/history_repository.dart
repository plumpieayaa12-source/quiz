import 'package:medic_reminder/core/database/database_helper.dart';
import 'package:medic_reminder/core/models/history_model.dart';

class HistoryRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<int> insertHistory(HistoryModel history) =>
      _dbHelper.insert('history', history.toMap());

  Future<List<HistoryModel>> getHistoryByUser(int userId) async {
    // Join medicines to filter by userId
    final db = await _dbHelper.database;
    final result = await db.rawQuery('''
      SELECT h.* FROM history h
      JOIN medicines m ON h.medicineId = m.id
      WHERE m.userId = ?
      ORDER BY h.date DESC, h.time DESC
    ''', [userId]);
    return result.map((e) => HistoryModel.fromMap(e)).toList();
  }

  Future<List<HistoryModel>> getHistoryByStatus(
      int userId, HistoryStatus status) async {
    final db = await _dbHelper.database;
    final result = await db.rawQuery('''
      SELECT h.* FROM history h
      JOIN medicines m ON h.medicineId = m.id
      WHERE m.userId = ? AND h.status = ?
      ORDER BY h.date DESC, h.time DESC
    ''', [userId, status.name]);
    return result.map((e) => HistoryModel.fromMap(e)).toList();
  }

  Future<int> deleteHistory(int id) => _dbHelper.delete(
        'history',
        where: 'id = ?',
        whereArgs: [id],
      );
}
