import '../../../core/notifications/notification_payload.dart';
import '../../../core/notifications/notification_service.dart';
import '../../../core/utils/birthday_calculator.dart';

class BirthdayNotificationScheduler {
  final NotificationService _notificationService;

  BirthdayNotificationScheduler(this._notificationService);

  // Schedule reminders for the next 10 years.
  static const int _yearsToSchedule = 10;

  // Generate a unique ID for each person, year and reminder type.
  int _notificationId(int birthdayId, int year, bool dayBefore) {
    return birthdayId * 1000 + (year % 100) * 2 + (dayBefore ? 1 : 0);
  }

  Future<void> scheduleBirthday({
    required int birthdayId,
    required String name,
    required DateTime dateOfBirth,
    required bool birthdayReminder,
    required bool dayBeforeReminder,
  }) async {
    // Remove previously scheduled reminders first.
    await cancelBirthday(birthdayId);

    if (!birthdayReminder && !dayBeforeReminder) return;

    final today = DateTime.now();

    for (int year = today.year; year <= today.year + _yearsToSchedule; year++) {
      // Uses the existing calculator, including February 29 handling.
      final birthday = BirthdayCalculator.nextBirthday(
        dateOfBirth,
        DateTime(year, 1, 1),
      );

      if (birthday.year != year) continue;

      // Birthday-day reminder at 9 AM.
      if (birthdayReminder) {
        final birthdayTime = DateTime(
          birthday.year,
          birthday.month,
          birthday.day,
          9,
        );

        if (birthdayTime.isAfter(DateTime.now())) {
          await _notificationService.schedule(
            id: _notificationId(birthdayId, year, false),
            title: 'Birthday today! 🎂',
            body: 'Today is $name\'s birthday!',
            scheduledAt: birthdayTime,
            payload: NotificationPayload(
              feature: 'birthday',
              recordId: birthdayId,
            ).encode(),
          );
        }
      }

      // One-day-before reminder at 9 AM.
      if (dayBeforeReminder) {
        final previousDay = birthday.subtract(const Duration(days: 1));

        final reminderTime = DateTime(
          previousDay.year,
          previousDay.month,
          previousDay.day,
          9,
        );

        if (reminderTime.isAfter(DateTime.now())) {
          await _notificationService.schedule(
            id: _notificationId(birthdayId, year, true),
            title: 'Birthday tomorrow 🎁',
            body: 'Tomorrow is $name\'s birthday!',
            scheduledAt: reminderTime,
            payload: NotificationPayload(
              feature: 'birthday',
              recordId: birthdayId,
            ).encode(),
          );
        }
      }
    }
  }

  Future<void> cancelBirthday(int birthdayId) async {
    final currentYear = DateTime.now().year;

    // Cancel existing reminders across the scheduling window.
    for (
      int year = currentYear - 1;
      year <= currentYear + _yearsToSchedule;
      year++
    ) {
      await _notificationService.cancel(
        _notificationId(birthdayId, year, false),
      );

      await _notificationService.cancel(
        _notificationId(birthdayId, year, true),
      );
    }
  }
}
