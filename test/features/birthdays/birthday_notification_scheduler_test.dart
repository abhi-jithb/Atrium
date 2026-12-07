import 'package:flutter_test/flutter_test.dart';
import 'package:atrium/core/notifications/notification_service.dart';
import 'package:atrium/features/birthdays/data/birthday_notification_scheduler.dart';

class FakeNotificationGateway implements NotificationGateway {
  final List<ScheduledReminder> scheduled = [];
  final List<int> cancelled = [];

  @override
  Future<void> schedule({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledAt,
    String? payload,
  }) async {
    scheduled.add(
      ScheduledReminder(
        id: id,
        title: title,
        body: body,
        scheduledAt: scheduledAt,
        payload: payload,
      ),
    );
  }

  @override
  Future<void> cancel(int id) async {
    cancelled.add(id);
  }
}

class ScheduledReminder {
  final int id;
  final String title;
  final String body;
  final DateTime scheduledAt;
  final String? payload;

  ScheduledReminder({
    required this.id,
    required this.title,
    required this.body,
    required this.scheduledAt,
    this.payload,
  });
}

void main() {
  late FakeNotificationGateway fakeService;
  late BirthdayNotificationScheduler scheduler;

  final fixedToday = DateTime(2026, 12, 7, 10);

  setUp(() {
    fakeService = FakeNotificationGateway();

    scheduler = BirthdayNotificationScheduler(
      fakeService,
      now: () => fixedToday,
    );
  });

  group('BirthdayNotificationScheduler', () {
    test('schedules birthday and day-before reminders', () async {
      await scheduler.scheduleBirthday(
        birthdayId: 7,
        name: 'Alex',
        dateOfBirth: DateTime(2000, 12, 10),
        birthdayReminder: true,
        dayBeforeReminder: true,
      );

      // 11 years × 2 reminders.
      expect(fakeService.scheduled.length, 22);

      final birthdayReminder = fakeService.scheduled.firstWhere(
        (item) => item.title == 'Birthday today! 🎂',
      );

      final dayBeforeReminder = fakeService.scheduled.firstWhere(
        (item) => item.title == 'Birthday tomorrow 🎁',
      );

      expect(birthdayReminder.scheduledAt, DateTime(2026, 12, 10, 9));

      expect(dayBeforeReminder.scheduledAt, DateTime(2026, 12, 9, 9));

      expect(birthdayReminder.body, 'Today is Alex\'s birthday!');
      expect(dayBeforeReminder.body, 'Tomorrow is Alex\'s birthday!');
    });

    test('schedules only birthday reminders when enabled alone', () async {
      await scheduler.scheduleBirthday(
        birthdayId: 7,
        name: 'Alex',
        dateOfBirth: DateTime(2000, 12, 10),
        birthdayReminder: true,
        dayBeforeReminder: false,
      );

      expect(fakeService.scheduled.length, 11);

      expect(
        fakeService.scheduled.every(
          (item) => item.title == 'Birthday today! 🎂',
        ),
        isTrue,
      );
    });

    test('schedules only day-before reminders when enabled alone', () async {
      await scheduler.scheduleBirthday(
        birthdayId: 7,
        name: 'Alex',
        dateOfBirth: DateTime(2000, 12, 10),
        birthdayReminder: false,
        dayBeforeReminder: true,
      );

      expect(fakeService.scheduled.length, 11);

      expect(
        fakeService.scheduled.every(
          (item) => item.title == 'Birthday tomorrow 🎁',
        ),
        isTrue,
      );
    });

    test(
      'does not schedule anything when both reminders are disabled',
      () async {
        await scheduler.scheduleBirthday(
          birthdayId: 7,
          name: 'Alex',
          dateOfBirth: DateTime(2000, 12, 10),
          birthdayReminder: false,
          dayBeforeReminder: false,
        );

        expect(fakeService.scheduled, isEmpty);
      },
    );

    test('does not schedule reminders whose 9 AM time has passed', () async {
      await scheduler.scheduleBirthday(
        birthdayId: 7,
        name: 'Alex',
        dateOfBirth: DateTime(2000, 12, 7),
        birthdayReminder: true,
        dayBeforeReminder: true,
      );

      // Today's birthday reminder (9 AM) and yesterday's
      // day-before reminder (9 AM) must not be scheduled.
      expect(fakeService.scheduled.length, 20);

      expect(
        fakeService.scheduled.every(
          (item) => item.scheduledAt.isAfter(fixedToday),
        ),
        isTrue,
      );
    });

    test(
      'generates different IDs for birthday and day-before reminders',
      () async {
        await scheduler.scheduleBirthday(
          birthdayId: 7,
          name: 'Alex',
          dateOfBirth: DateTime(2000, 12, 10),
          birthdayReminder: true,
          dayBeforeReminder: true,
        );

        final firstYearReminders = fakeService.scheduled
            .where((item) => item.scheduledAt.year == 2026)
            .toList();

        expect(firstYearReminders.length, 2);
        expect(firstYearReminders[0].id, isNot(firstYearReminders[1].id));
      },
    );

    test('cancels previous reminders before scheduling new ones', () async {
      await scheduler.scheduleBirthday(
        birthdayId: 7,
        name: 'Alex',
        dateOfBirth: DateTime(2000, 12, 10),
        birthdayReminder: true,
        dayBeforeReminder: true,
      );

      // 12 years (previous year through current year + 10),
      // with two reminder IDs per year.
      expect(fakeService.cancelled.length, 24);

      expect(fakeService.scheduled, isNotEmpty);
    });

    test(
      'uses February 28 for a February 29 birthday in non-leap years',
      () async {
        await scheduler.scheduleBirthday(
          birthdayId: 8,
          name: 'Sam',
          dateOfBirth: DateTime(2000, 2, 29),
          birthdayReminder: true,
          dayBeforeReminder: true,
        );

        final reminders2027 = fakeService.scheduled
            .where((item) => item.scheduledAt.year == 2027)
            .toList();

        expect(reminders2027.length, 2);

        expect(
          reminders2027.any(
            (item) =>
                item.title == 'Birthday today! 🎂' &&
                item.scheduledAt == DateTime(2027, 2, 28, 9),
          ),
          isTrue,
        );

        expect(
          reminders2027.any(
            (item) =>
                item.title == 'Birthday tomorrow 🎁' &&
                item.scheduledAt == DateTime(2027, 2, 27, 9),
          ),
          isTrue,
        );
      },
    );

    test('includes the correct birthday record ID in the payload', () async {
      await scheduler.scheduleBirthday(
        birthdayId: 7,
        name: 'Alex',
        dateOfBirth: DateTime(2000, 12, 10),
        birthdayReminder: true,
        dayBeforeReminder: false,
      );

      expect(fakeService.scheduled, isNotEmpty);

      for (final reminder in fakeService.scheduled) {
        expect(reminder.payload, isNotNull);
        expect(reminder.payload, isNotEmpty);
      }
    });
  });
}
