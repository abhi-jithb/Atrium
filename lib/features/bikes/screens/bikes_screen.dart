import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/bikes_providers.dart';

class BikesScreen extends ConsumerWidget {
  const BikesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bikes = ref.watch(bikesStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My Bikes')),
      body: bikes.when(
        data: (bikeList) {
          if (bikeList.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.two_wheeler_outlined,
                    size: 56,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text('No bikes added yet', style: TextStyle(fontSize: 18)),
                  SizedBox(height: 8),
                  Text(
                    'Add your bike to start tracking it.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: bikeList.length,
            itemBuilder: (context, index) {
              final bike = bikeList[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: const CircleAvatar(child: Icon(Icons.two_wheeler)),
                  title: Text(
                    '${bike.brand} ${bike.model}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      [
                            if (bike.registrationNumber != null &&
                                bike.registrationNumber!.isNotEmpty)
                              bike.registrationNumber!,
                            if (bike.manufacturingYear != null)
                              'Year: ${bike.manufacturingYear}',
                          ].join(' · ').isEmpty
                          ? 'No additional details'
                          : [
                              if (bike.registrationNumber != null &&
                                  bike.registrationNumber!.isNotEmpty)
                                bike.registrationNumber!,
                              if (bike.manufacturingYear != null)
                                'Year: ${bike.manufacturingYear}',
                            ].join(' · '),
                    ),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    context.push('/bikes/${bike.id}');
                  },
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) =>
            Center(child: Text('Something went wrong: $error')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/bikes/add');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
