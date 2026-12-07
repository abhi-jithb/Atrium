import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../../core/notifications/notification_payload.dart';
import '../../../core/notifications/notification_service.dart';

class BikeNotificationScheduler {
  final NotificationService _notificationService;

  BikeNotificationScheduler(this._notificationService);

  static const int _insuranceIdBase = 0x40000000;
  static const int _pucIdBase = 0x41000000;
  static const int _purchaseIdBase = 0x42000000;
  static const int _serviceIdBase = 0x50000000;

  DateTime _atNine(DateTime date) {
    return DateTime(date.year, date.month, date.day, 9);
  }

  Future<void> _scheduleDocumentReminders({
    required int bikeId,
    required String brand,
    required String model,
    required DateTime? expiry,
    required int idBase,
    required String title,
    required String documentName,
  }) async {
    // Remove previous reminders before scheduling updated dates.
    await _notificationService.cancel(idBase + bikeId * 2);
    await _notificationService.cancel(idBase + bikeId * 2 + 1);

    if (expiry == null) return;

    final expiryDate = DateTime(expiry.year, expiry.month, expiry.day);

    const reminders = [(daysBefore: 30, slot: 0), (daysBefore: 14, slot: 1)];

    for (final reminder in reminders) {
      final reminderDate = expiryDate.subtract(
        Duration(days: reminder.daysBefore),
      );

      final scheduledAt = _atNine(reminderDate);

      if (!scheduledAt.isAfter(DateTime.now())) continue;

      await _notificationService.schedule(
        id: idBase + bikeId * 2 + reminder.slot,
        title: title,
        body:
            '${brand.trim()} ${model.trim()} ${documentName.trim()} expires in '
            '${reminder.daysBefore} days. Please renew it.',
        scheduledAt: scheduledAt,
        payload: NotificationPayload(
          feature: 'bike',
          recordId: bikeId,
        ).encode(),
      );
    }
  }

  Future<void> scheduleInsurance({
    required int bikeId,
    required String brand,
    required String model,
    required DateTime? insuranceExpiry,
  }) {
    return _scheduleDocumentReminders(
      bikeId: bikeId,
      brand: brand,
      model: model,
      expiry: insuranceExpiry,
      idBase: _insuranceIdBase,
      title: 'Bike insurance renewal',
      documentName: 'insurance',
    );
  }

  Future<void> schedulePuc({
    required int bikeId,
    required String brand,
    required String model,
    required DateTime? pucExpiry,
  }) {
    return _scheduleDocumentReminders(
      bikeId: bikeId,
      brand: brand,
      model: model,
      expiry: pucExpiry,
      idBase: _pucIdBase,
      title: 'Bike PUC renewal',
      documentName: 'PUC certificate',
    );
  }

  Future<void> schedulePurchaseAnniversary({
    required int bikeId,
    required String brand,
    required String model,
    required DateTime? purchaseDate,
  }) async {
    final notificationId = _purchaseIdBase + bikeId;

    await _notificationService.cancel(notificationId);

    if (purchaseDate == null) return;

    final now = DateTime.now();

    // Use February 28 for February 29 purchases every year.
    final anniversaryDay = purchaseDate.month == 2 && purchaseDate.day == 29
        ? 28
        : purchaseDate.day;

    var nextAnniversary = DateTime(
      now.year,
      purchaseDate.month,
      anniversaryDay,
      9,
    );

    if (!nextAnniversary.isAfter(now)) {
      nextAnniversary = DateTime(
        now.year + 1,
        purchaseDate.month,
        anniversaryDay,
        9,
      );
    }

    await _notificationService.schedule(
      id: notificationId,
      title: 'Bike ownership anniversary',
      body: '$brand $model: another year since your purchase!',
      scheduledAt: nextAnniversary,
      payload: NotificationPayload(feature: 'bike', recordId: bikeId).encode(),
      matchDateTimeComponents: DateTimeComponents.dateAndTime,
    );
  }

  Future<void> cancelInsurance(int bikeId) async {
    await _notificationService.cancel(_insuranceIdBase + bikeId * 2);
    await _notificationService.cancel(_insuranceIdBase + bikeId * 2 + 1);
  }

  Future<void> cancelPuc(int bikeId) async {
    await _notificationService.cancel(_pucIdBase + bikeId * 2);
    await _notificationService.cancel(_pucIdBase + bikeId * 2 + 1);
  }

  Future<void> cancelPurchaseAnniversary(int bikeId) {
    return _notificationService.cancel(_purchaseIdBase + bikeId);
  }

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

  Future<void> cancelServiceDueDate(int recordId) {
    return _notificationService.cancel(_serviceIdBase + recordId);
  }
}
