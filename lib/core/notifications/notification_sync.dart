import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../database/database_provider.dart';
import '../../features/birthdays/data/birthday_notification_scheduler.dart';
import '../../features/bikes/data/bike_notification_scheduler.dart';
import 'notification_service.dart';

class NotificationSync extends ConsumerStatefulWidget {
  final Widget child;

  const NotificationSync({super.key, required this.child});

  @override
  ConsumerState<NotificationSync> createState() => _NotificationSyncState();
}

class _NotificationSyncState extends ConsumerState<NotificationSync> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(_syncNotifications());
      }
    });
  }

  Future<void> _syncNotifications() async {
    final notificationService = NotificationService.instance;

    // 1. Restore birthday reminders.
    try {
      final birthdays = await ref
          .read(birthdaysRepositoryProvider)
          .watchAll()
          .first;

      final scheduler = BirthdayNotificationScheduler(notificationService);

      for (final birthday in birthdays) {
        await scheduler.scheduleBirthday(
          birthdayId: birthday.id,
          name: birthday.name,
          dateOfBirth: birthday.dateOfBirth,
          birthdayReminder: birthday.birthdayReminder,
          dayBeforeReminder: birthday.dayBeforeReminder,
        );
      }

      debugPrint('Atrium: Birthday reminders synchronized.');
    } catch (error) {
      debugPrint('Atrium: Birthday sync failed: $error');
    }

    // 2. Restore bike insurance reminders.
    try {
      final bikes = await ref.read(bikesRepositoryProvider).watchAll().first;

      final scheduler = BikeNotificationScheduler(notificationService);

      for (final bike in bikes) {
        await scheduler.scheduleInsurance(
          bikeId: bike.id,
          brand: bike.brand,
          model: bike.model,
          insuranceExpiry: bike.insuranceExpiry,
        );
        await scheduler.schedulePuc(
          bikeId: bike.id,
          brand: bike.brand,
          model: bike.model,
          pucExpiry: bike.pucExpiry,
        );
        await scheduler.schedulePurchaseAnniversary(
          bikeId: bike.id,
          brand: bike.brand,
          model: bike.model,
          purchaseDate: bike.purchaseDate,
        );
      }

      debugPrint('Atrium: Bike insurance reminders synchronized.');

      // 3. Restore service due-date reminders.
      final serviceRepository = ref.read(bikeServiceRecordsRepositoryProvider);

      for (final bike in bikes) {
        final records = await serviceRepository.watchForBike(bike.id).first;

        for (final record in records) {
          await scheduler.scheduleServiceDueDate(
            recordId: record.id,
            bikeId: bike.id,
            bikeName: '${bike.brand} ${bike.model}',
            nextDueDate: record.nextDueDate,
          );
        }
      }

      debugPrint('Atrium: Bike service reminders synchronized.');
    } catch (error) {
      debugPrint('Atrium: Bike sync failed: $error');
    }

    final enabled = await notificationService.areNotificationsEnabled();

    debugPrint('NOTIFICATIONS ENABLED: $enabled');

    final pending = await notificationService.getPendingNotifications();

    debugPrint('PENDING NOTIFICATIONS: ${pending.length}');

    for (final notification in pending) {
      debugPrint(
        'ID: ${notification.id} | '
        'TITLE: ${notification.title} | '
        'BODY: ${notification.body}',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
