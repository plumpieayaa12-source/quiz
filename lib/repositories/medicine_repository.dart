import 'package:medic_reminder/core/database/database_helper.dart';
import 'package:medic_reminder/core/models/medicine_model.dart';

class MedicineRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<int> insertMedicine(MedicineModel med) =>
      _dbHelper.insert('medicines', med.toMap());

  Future<int> updateMedicine(MedicineModel med) => _dbHelper.update(
        'medicines',
        med.toMap(),
        where: 'id = ?',
        whereArgs: [med.id],
      );

  Future<int> deleteMedicine(int id) => _dbHelper.delete(
        'medicines',
        where: 'id = ?',
        whereArgs: [id],
      );

  Future<List<MedicineModel>> getAllMedicines(int userId) async {
    final result = await _dbHelper.queryWhere('medicines',
        where: 'userId = ?', whereArgs: [userId]);
    return result.map((e) => MedicineModel.fromMap(e)).toList();
  }

  Future<List<MedicineModel>> searchMedicine(
      int userId, String keyword) async {
    final result = await _dbHelper.queryWhere('medicines',
        where: 'userId = ? AND name LIKE ?',
        whereArgs: [userId, '%$keyword%']);
    return result.map((e) => MedicineModel.fromMap(e)).toList();
  }

  Future<List<MedicineModel>> filterActive(int userId) async {
    final result = await _dbHelper.queryWhere('medicines',
        where: 'userId = ? AND isActive = 1', whereArgs: [userId]);
    return result.map((e) => MedicineModel.fromMap(e)).toList();
  }
}
