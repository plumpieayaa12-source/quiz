import 'package:flutter/material.dart';
import 'package:medic_reminder/core/models/history_model.dart';
import 'package:medic_reminder/repositories/history_repository.dart';

class HistoryProvider extends ChangeNotifier {
  final HistoryRepository _repo = HistoryRepository();

  List<HistoryModel> _history = [];
  int? _userId;

  List<HistoryModel> get history => _history;
  int? get userId => _userId;

  void updateUser(int? uid) {
    _userId = uid;
    if (uid != null) loadHistory();
  }

  Future<void> loadHistory() async {
    if (_userId == null) return;
    _history = await _repo.getHistoryByUser(_userId!);
    notifyListeners();
  }

  Future<void> addEntry(HistoryModel entry) async {
    await _repo.insertHistory(entry);
    await loadHistory();
  }

  Future<void> filterByStatus(HistoryStatus status) async {
    if (_userId == null) return;
    _history = await _repo.getHistoryByStatus(_userId!, status);
    notifyListeners();
  }
}
