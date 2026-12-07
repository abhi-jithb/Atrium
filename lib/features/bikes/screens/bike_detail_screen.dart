import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/date_formatter.dart';
import '../../../core/notifications/notification_service.dart';
import '../providers/bikes_providers.dart';
import '../providers/bike_service_records_providers.dart';
import '../providers/bike_expenses_providers.dart';
import '../data/bike_notification_scheduler.dart';
import '../../../database/database_provider.dart';

class BikeDetailScreen extends ConsumerWidget {
  final int bikeId;

  const BikeDetailScreen({super.key, required this.bikeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bikeAsync = ref.watch(bikeDetailProvider(bikeId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bike Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {
              context.push('/bikes/edit/$bikeId');
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              final shouldDelete = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Delete bike?'),
                  content: const Text(
                    'This will permanently delete this bike profile.',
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

              if (shouldDelete != true || !context.mounted) return;

              final scheduler = BikeNotificationScheduler(
                NotificationService.instance,
              );

              final serviceRepository = ref.read(
                bikeServiceRecordsRepositoryProvider,
              );

              final serviceRecords = await serviceRepository
                  .watchForBike(bikeId)
                  .first;

              await ref.read(bikesRepositoryProvider).delete(bikeId);

              await scheduler.cancelInsurance(bikeId);
              await scheduler.cancelPuc(bikeId);
              await scheduler.cancelPurchaseAnniversary(bikeId);

              for (final record in serviceRecords) {
                await scheduler.cancelServiceDueDate(record.id);
              }

              ref.invalidate(bikesStreamProvider);

              if (context.mounted) {
                context.pop();
              }
            },
          ),
        ],
      ),
      body: bikeAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) =>
            Center(child: Text('Could not load bike: $error')),
        data: (bike) {
          if (bike == null) {
            return const Center(child: Text('Bike not found'));
          }

          final bikeName = '${bike.brand} ${bike.model}';

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.two_wheeler, size: 64),
                const SizedBox(height: 16),

                Text(
                  bikeName,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                if (bike.registrationNumber != null)
                  Text(
                    bike.registrationNumber!,
                    style: const TextStyle(color: Colors.grey, fontSize: 16),
                  ),

                const SizedBox(height: 28),

                const Text(
                  'Bike Information',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                _InfoTile(
                  icon: Icons.palette_outlined,
                  label: 'Colour',
                  value: bike.color,
                ),
                _InfoTile(
                  icon: Icons.calendar_today_outlined,
                  label: 'Manufacturing year',
                  value: bike.manufacturingYear?.toString(),
                ),

                const SizedBox(height: 24),

                const Text(
                  'Ownership Details',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                _InfoTile(
                  icon: Icons.shopping_bag_outlined,
                  label: 'Purchase date',
                  value: bike.purchaseDate == null
                      ? null
                      : AppDateFormatter.formatDate(bike.purchaseDate!),
                ),
                _InfoTile(
                  icon: Icons.shield_outlined,
                  label: 'Insurance expiry',
                  value: bike.insuranceExpiry == null
                      ? null
                      : AppDateFormatter.formatDate(bike.insuranceExpiry!),
                ),
                _InfoTile(
                  icon: Icons.verified_user_outlined,
                  label: 'PUC certificate expiry',
                  value: bike.pucExpiry == null
                      ? null
                      : AppDateFormatter.formatDate(bike.pucExpiry!),
                ),

                const SizedBox(height: 28),

                // Service history
                _ServiceHistorySection(bikeId: bikeId),

                const SizedBox(height: 28),

                // Bike expenses
                _ExpenseSummarySection(bikeId: bikeId, bikeName: bikeName),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.grey),
      title: Text(label),
      subtitle: Text(value == null || value!.isEmpty ? 'Not added' : value!),
    );
  }
}

class _ServiceHistorySection extends ConsumerWidget {
  final int bikeId;

  const _ServiceHistorySection({required this.bikeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recordsAsync = ref.watch(bikeServiceRecordsStreamProvider(bikeId));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Service History',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            TextButton.icon(
              onPressed: () {
                context.push('/bikes/$bikeId/service/add');
              },
              icon: const Icon(Icons.add),
              label: const Text('Add'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        recordsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stack) =>
              Text('Could not load service records: $error'),
          data: (records) {
            if (records.isEmpty) {
              return Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1B1C20),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.build_outlined, size: 32, color: Colors.grey),
                    SizedBox(height: 10),
                    Text(
                      'No service records yet',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              );
            }

            return Column(
              children: records.map((record) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    onTap: () {
                      context.push('/bikes/$bikeId/service/${record.id}');
                    },
                    leading: const Icon(Icons.build_outlined),
                    title: Text(record.workPerformed),
                    subtitle: Text(
                      '${AppDateFormatter.formatDate(record.serviceDate)}'
                      '${record.odometerReading != null ? ' · ${record.odometerReading} km' : ''}',
                    ),
                    trailing: record.amount == null
                        ? null
                        : Text(
                            '₹${record.amount!.toStringAsFixed(0)}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}

class _ExpenseSummarySection extends ConsumerWidget {
  final int bikeId;
  final String bikeName;

  const _ExpenseSummarySection({required this.bikeId, required this.bikeName});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totalAsync = ref.watch(bikeExpenseTotalProvider(bikeId));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Expenses',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            TextButton.icon(
              onPressed: () {
                context.push(
                  '/bikes/$bikeId/expenses'
                  '?name=${Uri.encodeComponent(bikeName)}',
                );
              },
              icon: const Icon(Icons.receipt_long_outlined),
              label: const Text('View all'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.account_balance_wallet_outlined),
            title: const Text('Total bike expenses'),
            subtitle: const Text('All recorded expenses'),
            trailing: totalAsync.when(
              data: (total) => Text(
                '₹${total.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              loading: () => const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              error: (_, _) => const Text('Unavailable'),
            ),
            onTap: () {
              context.push(
                '/bikes/$bikeId/expenses'
                '?name=${Uri.encodeComponent(bikeName)}',
              );
            },
          ),
        ),
      ],
    );
  }
}
