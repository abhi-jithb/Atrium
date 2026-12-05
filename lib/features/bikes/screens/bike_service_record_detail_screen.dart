import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/date_formatter.dart';
import '../../../database/database_provider.dart';
import '../providers/bike_service_records_providers.dart';

import '../data/bike_notification_scheduler.dart';
import '../../../core/notifications/notification_service.dart';

class BikeServiceRecordDetailScreen extends ConsumerWidget {
  final int bikeId;
  final int recordId;

  const BikeServiceRecordDetailScreen({
    super.key,
    required this.bikeId,
    required this.recordId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recordAsync = ref.watch(bikeServiceRecordDetailProvider(recordId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Service Record'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {
              context.push('/bikes/$bikeId/service/$recordId/edit');
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Delete service record?'),
                  content: const Text(
                    'This service record will be permanently deleted.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text('Delete'),
                    ),
                  ],
                ),
              );

              if (confirm != true) return;

              final scheduler = BikeNotificationScheduler(
                NotificationService.instance,
              );

              // Delete the service record.
              await ref
                  .read(bikeServiceRecordsRepositoryProvider)
                  .delete(recordId);

              // Cancel its scheduled reminder.
              await scheduler.cancelServiceDueDate(recordId);

              ref.invalidate(bikeServiceRecordsStreamProvider(bikeId));
              ref.invalidate(bikeServiceRecordDetailProvider(recordId));

              if (context.mounted) {
                context.pop();
              }
            },
          ),
        ],
      ),
      body: recordAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) =>
            Center(child: Text('Could not load record: $error')),
        data: (record) {
          if (record == null) {
            return const Center(child: Text('Service record not found'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.build_circle_outlined, size: 56),
                const SizedBox(height: 16),

                Text(
                  record.workPerformed,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 28),

                _RecordInfo(
                  label: 'Service date',
                  value: AppDateFormatter.formatDate(record.serviceDate),
                  icon: Icons.calendar_today_outlined,
                ),

                _RecordInfo(
                  label: 'Odometer reading',
                  value: record.odometerReading == null
                      ? null
                      : '${record.odometerReading} km',
                  icon: Icons.speed_outlined,
                ),

                _RecordInfo(
                  label: 'Amount',
                  value: record.amount == null
                      ? null
                      : '₹${record.amount!.toStringAsFixed(2)}',
                  icon: Icons.currency_rupee,
                ),

                _RecordInfo(
                  label: 'Next due date',
                  value: record.nextDueDate == null
                      ? null
                      : AppDateFormatter.formatDate(record.nextDueDate!),
                  icon: Icons.event_outlined,
                ),

                const SizedBox(height: 20),

                const Text(
                  'Notes',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                Text(
                  record.notes?.isNotEmpty == true
                      ? record.notes!
                      : 'No notes added',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _RecordInfo extends StatelessWidget {
  final String label;
  final String? value;
  final IconData icon;

  const _RecordInfo({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.grey),
      title: Text(label),
      subtitle: Text(value ?? 'Not added'),
    );
  }
}
