import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:medic_reminder/core/models/medicine_model.dart';
import 'package:medic_reminder/repositories/medicine_repository.dart';
import 'package:medic_reminder/services/notification_service.dart';

class MedicineProvider extends ChangeNotifier {
  final MedicineRepository _medRepo = MedicineRepository();
  final NotificationService _notificationService = NotificationService();

  List<MedicineModel> _medicines = [];
  int? _userId;

  List<MedicineModel> get medicines => _medicines;
  int? get userId => _userId;

  void updateUser(int? uid) {
    _userId = uid;
    if (uid != null) {
      loadMedicines();
    } else {
      _medicines = [];
    }
  }

  Future<void> loadMedicines() async {
    if (_userId == null) return;
    _medicines = await _medRepo.getAllMedicines(_userId!);
    notifyListeners();
  }

  Future<void> addMedicine(MedicineModel medicine, List<TimeOfDay> times) async {
    final timesJson = jsonEncode(times.map((t) => '${t.hour}:${t.minute}').toList());
    final now = DateTime.now().toIso8601String();
    final newMed = MedicineModel(
      userId: _userId!,
      name: medicine.name,
      dose: medicine.dose,
      frequency: medicine.frequency,
      times: timesJson,
      duration: medicine.duration,
      startDate: medicine.startDate,
      endDate: medicine.endDate,
      photo: medicine.photo,
      note: medicine.note,
      isActive: medicine.isActive,
      createdAt: now,
    );
    final id = await _medRepo.insertMedicine(newMed);
    await loadMedicines();
    // schedule notifications for each time
    await _scheduleNotificationsForMedicine(newMed.copyWith(id: id));
  }

  Future<void> editMedicine(MedicineModel medicine, List<TimeOfDay> times) async {
    final timesJson = jsonEncode(times.map((t) => '${t.hour}:${t.minute}').toList());
    final updated = medicine.copyWith(times: timesJson);
    await _medRepo.updateMedicine(updated);
    await loadMedicines();
    await _notificationService.cancelMedicineNotifications(updated.id!);
    await _scheduleNotificationsForMedicine(updated);
  }

  Future<void> deleteMedicine(int id) async {
    await _medRepo.deleteMedicine(id);
    await _notificationService.cancelMedicineNotifications(id);
    await loadMedicines();
  }

  Future<void> markAsCompleted(MedicineModel medicine) async {
    if (medicine.id == null) return;
    final updated = medicine.copyWith(isActive: false);
    await _medRepo.updateMedicine(updated);
    await _notificationService.cancelMedicineNotifications(medicine.id!);
    await loadMedicines();
  }

  Future<void> _scheduleNotificationsForMedicine(MedicineModel med) async {
    // Decode times
    final List<dynamic> timeList = jsonDecode(med.times);
    for (var tStr in timeList) {
      final parts = (tStr as String).split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      await _notificationService.scheduleDailyNotification(
        medicineId: med.id!,
        title: 'Sudah waktunya minum ${med.name}',
        body: '${med.dose} - ${med.name}',
        hour: hour,
        minute: minute,
      );
    }
  }
}
