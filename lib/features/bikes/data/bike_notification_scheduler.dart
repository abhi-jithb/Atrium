import '../../../core/notifications/notification_payload.dart';
import '../../../core/notifications/notification_service.dart';

class BikeNotificationScheduler {
  final NotificationService _notificationService;

  BikeNotificationScheduler(this._notificationService);

  static const int _insuranceIdBase = 0x40000000;
  static const int _serviceIdBase = 0x50000000;

  DateTime _atNine(DateTime date) {
    return DateTime(date.year, date.month, date.day, 9);
  }

  // --------------------------------------------------
  // BIKE INSURANCE
  // --------------------------------------------------

  Future<void> scheduleInsurance({
    required int bikeId,
    required String brand,
    required String model,
    required DateTime? insuranceExpiry,
  }) async {
    await cancelInsurance(bikeId);

    if (insuranceExpiry == null) return;

    final expiryDate = DateTime(
      insuranceExpiry.year,
      insuranceExpiry.month,
      insuranceExpiry.day,
    );

    final reminders = [
      (daysBefore: 30, suffix: '30 days'),
      (daysBefore: 7, suffix: '7 days'),
    ];

    for (final reminder in reminders) {
      final reminderDate = expiryDate.subtract(
        Duration(days: reminder.daysBefore),
      );

      final scheduledAt = _atNine(reminderDate);

      if (!scheduledAt.isAfter(DateTime.now())) continue;

      await _notificationService.schedule(
        id: _insuranceIdBase + bikeId * 2 + (reminder.daysBefore == 7 ? 1 : 0),
        title: 'Bike insurance reminder',
        body: '$brand $model insurance expires in ${reminder.suffix}.',
        scheduledAt: scheduledAt,
        payload: NotificationPayload(
          feature: 'bike',
          recordId: bikeId,
        ).encode(),
      );
    }
  }

  Future<void> cancelInsurance(int bikeId) async {
    await _notificationService.cancel(_insuranceIdBase + bikeId * 2);

    await _notificationService.cancel(_insuranceIdBase + bikeId * 2 + 1);
  }

  // --------------------------------------------------
  // BIKE SERVICE
  // --------------------------------------------------

  Future<void> scheduleServiceDueDate({
    required int recordId,
    required int bikeId,
    required String bikeName,
    required DateTime? nextDueDate,
  }) async {
    await cancelServiceDueDate(recordId);

    if (nextDueDate == null) return;

    final scheduledAt = _atNine(nextDueDate);

    if (!scheduledAt.isAfter(DateTime.now())) return;

    await _notificationService.schedule(
      id: _serviceIdBase + recordId,
      title: 'Bike service due',
      body: '$bikeName has a scheduled service due today.',
      scheduledAt: scheduledAt,
      payload: NotificationPayload(
        feature: 'bike_service',
        recordId: recordId,
        parentId: bikeId,
      ).encode(),
    );
  }

  Future<void> cancelServiceDueDate(int recordId) async {
    await _notificationService.cancel(_serviceIdBase + recordId);
  }
}
