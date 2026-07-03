class NotificationService {
  static final NotificationService _instance = NotificationService._internal();

  factory NotificationService() => _instance;

  NotificationService._internal();

  Future<void> init() async {
    // Notification scheduling is disabled in this build to keep the app compatible.
  }

  Future<void> scheduleDailyNotification({
    required int medicineId,
    required String title,
    required String body,
    required int hour,
    required int minute,
  }) async {
    // Intentionally left empty.
  }

  Future<void> cancelMedicineNotifications(int medicineId) async {
    // Intentionally left empty.
  }
}
