class MedicineModel {
  final int? id;
  final int userId;
  final String name;
  final String dose;
  final int frequency; // times per day
  final String times; // JSON encoded list of TimeOfDay strings
  final int duration; // days
  final String startDate; // YYYY-MM-DD
  final String endDate; // YYYY-MM-DD
  final String? photo; // local path
  final String? note;
  final bool isActive;
  final String createdAt;

  MedicineModel({
    this.id,
    required this.userId,
    required this.name,
    required this.dose,
    required this.frequency,
    required this.times,
    required this.duration,
    required this.startDate,
    required this.endDate,
    this.photo,
    this.note,
    required this.isActive,
    required this.createdAt,
  });

  factory MedicineModel.fromMap(Map<String, dynamic> map) => MedicineModel(
        id: map['id'] as int?,
        userId: map['userId'] as int,
        name: map['name'] as String,
        dose: map['dose'] as String,
        frequency: map['frequency'] as int,
        times: map['times'] as String,
        duration: map['duration'] as int,
        startDate: map['startDate'] as String,
        endDate: map['endDate'] as String,
        photo: map['photo'] as String?,
        note: map['note'] as String?,
        isActive: (map['isActive'] as int) == 1,
        createdAt: map['createdAt'] as String,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'userId': userId,
        'name': name,
        'dose': dose,
        'frequency': frequency,
        'times': times,
        'duration': duration,
        'startDate': startDate,
        'endDate': endDate,
        'photo': photo,
        'note': note,
        'isActive': isActive ? 1 : 0,
        'createdAt': createdAt,
      };

  MedicineModel copyWith({
    int? id,
    int? userId,
    String? name,
    String? dose,
    int? frequency,
    String? times,
    int? duration,
    String? startDate,
    String? endDate,
    String? photo,
    String? note,
    bool? isActive,
    String? createdAt,
  }) {
    return MedicineModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      dose: dose ?? this.dose,
      frequency: frequency ?? this.frequency,
      times: times ?? this.times,
      duration: duration ?? this.duration,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      photo: photo ?? this.photo,
      note: note ?? this.note,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
