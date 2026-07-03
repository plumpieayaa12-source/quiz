enum HistoryStatus { diminum, terlewat, akanDatang }

class HistoryModel {
  final int? id;
  final int medicineId;
  final String date; // YYYY-MM-DD
  final String time; // HH:mm
  final HistoryStatus status;
  final String createdAt;

  HistoryModel({
    this.id,
    required this.medicineId,
    required this.date,
    required this.time,
    required this.status,
    required this.createdAt,
  });

  factory HistoryModel.fromMap(Map<String, dynamic> map) => HistoryModel(
        id: map['id'] as int?,
        medicineId: map['medicineId'] as int,
        date: map['date'] as String,
        time: map['time'] as String,
        status: HistoryStatus.values.firstWhere(
            (e) => e.name == map['status'] as String),
        createdAt: map['createdAt'] as String,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'medicineId': medicineId,
        'date': date,
        'time': time,
        'status': status.name,
        'createdAt': createdAt,
      };
}
