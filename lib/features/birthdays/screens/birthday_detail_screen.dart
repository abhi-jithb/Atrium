import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../database/database_provider.dart';
import '../providers/birthdays_providers.dart';

import '../../../core//utils/birthday_calculator.dart';
import '../../../core/utils/date_formatter.dart';

import '../data/birthday_notification_scheduler.dart';
import '../../../core/notifications/notification_service.dart';

class BirthdayDetailScreen extends ConsumerWidget {
  final int birthdayId;

  const BirthdayDetailScreen({super.key, required this.birthdayId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final birthdayAsync = ref.watch(birthdayDetailProvider(birthdayId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Birthday Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Edit',
            onPressed: () {
              context.push('/birthdays/edit/$birthdayId');
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Delete',
            onPressed: () {
              _deleteBirthday(context, ref);
            },
          ),
        ],
      ),
      body: birthdayAsync.when(
        data: (person) {
          if (person == null) {
            return const Center(child: Text('Birthday record not found.'));
          }

          final today = DateTime.now();

          final nextBirthday = BirthdayCalculator.nextBirthday(
            person.dateOfBirth,
            today,
          );

          final daysRemaining = BirthdayCalculator.daysUntilBirthday(
            person.dateOfBirth,
            today,
          );

          final age = BirthdayCalculator.ageOnNextBirthday(
            person.dateOfBirth,
            today,
          );

          final category = switch (person.category) {
            'family' => 'Family',
            'friends' => 'Friends',
            'favourites' => 'Favourites',
            _ => 'Unclassified',
          };

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 42,
                        child: Icon(Icons.cake_outlined, size: 38),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        person.name,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Chip(label: Text(category)),
                      const SizedBox(height: 8),
                      Text(
                        'Turns $age · ${daysRemaining == 0 ? 'Birthday today!' : 'In $daysRemaining days'}',
                        style: const TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Next birthday: ${AppDateFormatter.formatDate(nextBirthday)}',
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                _sectionTitle('Personal Information'),

                _detailRow(
                  'Date of birth',
                  AppDateFormatter.formatDate(person.dateOfBirth),
                ),

                _detailRow('Phone number', person.phone ?? 'Not provided'),

                const SizedBox(height: 24),

                _sectionTitle('Notes'),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    person.notes?.trim().isNotEmpty == true
                        ? person.notes!
                        : 'No notes added.',
                    style: const TextStyle(height: 1.6),
                  ),
                ),

                const SizedBox(height: 24),

                _sectionTitle('Reminders'),

                _detailRow(
                  'Birthday reminder',
                  person.birthdayReminder ? 'Enabled' : 'Disabled',
                ),

                _detailRow(
                  'One day before',
                  person.dayBeforeReminder ? 'Enabled' : 'Disabled',
                ),

                if (person.phone != null &&
                    person.phone!.trim().isNotEmpty) ...[
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // Contact actions will be connected next.
                      },
                      icon: const Icon(Icons.phone_outlined),
                      label: const Text('Contact'),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) =>
            Center(child: Text('Something went wrong: $error')),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(color: Colors.grey)),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(value, textAlign: TextAlign.end)),
        ],
      ),
    );
  }

  Future<void> _deleteBirthday(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete birthday?'),
          content: const Text(
            'This will permanently delete this birthday record.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) return;

    try {
      final repository = ref.read(birthdaysRepositoryProvider);

      final scheduler = BirthdayNotificationScheduler(
        NotificationService.instance,
      );

      await scheduler.cancelBirthday(birthdayId);
      await repository.delete(birthdayId);

      ref.invalidate(birthdaysStreamProvider);
      ref.invalidate(birthdayDetailProvider(birthdayId));

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Birthday deleted successfully')),
      );

      context.pop();
    } catch (error) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not delete birthday: $error')),
      );
    }
  }
}
