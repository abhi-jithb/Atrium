import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/bikes_providers.dart';

// Grand Line colour palette.
const _deepSea = Color(0xFF071A2E);
const _ocean = Color(0xFF0E3A5C);
const _parchment = Color(0xFFF2DFB0);
const _ink = Color(0xFF3B2412);
const _strawRed = Color(0xFFC62828);
const _gold = Color(0xFFFFC43D);

class BikesScreen extends ConsumerWidget {
  const BikesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bikes = ref.watch(bikesStreamProvider);

    return Scaffold(
      backgroundColor: _deepSea,

      appBar: AppBar(
        backgroundColor: _deepSea,
        foregroundColor: _parchment,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'My Bikes',
          style: TextStyle(
            fontFamily: 'serif',
            fontWeight: FontWeight.w900,
            fontSize: 22,
            letterSpacing: 1.2,
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(3),
          child: ColoredBox(
            color: _strawRed,
            child: SizedBox(width: double.infinity, height: 3),
          ),
        ),
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_deepSea, _ocean],
          ),
        ),

        child: bikes.when(
          data: (bikeList) {
            if (bikeList.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.two_wheeler_outlined, size: 56, color: _gold),
                    SizedBox(height: 16),
                    Text(
                      'No bikes added yet',
                      style: TextStyle(
                        color: _parchment,
                        fontFamily: 'serif',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Add your bike to start tracking it.',
                      style: TextStyle(color: _parchment, fontSize: 14),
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

                // Prepare optional bike details.
                final details = [
                  if (bike.registrationNumber != null &&
                      bike.registrationNumber!.trim().isNotEmpty)
                    bike.registrationNumber!.trim(),
                  if (bike.manufacturingYear != null)
                    'Year: ${bike.manufacturingYear}',
                ];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Material(
                    color: _parchment,
                    elevation: 4,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: const BorderSide(color: _ink, width: 2),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      splashColor: _strawRed.withValues(alpha: 0.2),

                      leading: const CircleAvatar(
                        backgroundColor: _ocean,
                        child: Icon(Icons.two_wheeler, color: _gold),
                      ),

                      title: Text(
                        '${bike.brand} ${bike.model}',
                        style: const TextStyle(
                          color: _ink,
                          fontFamily: 'serif',
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                        ),
                      ),

                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          details.isEmpty
                              ? 'No additional details'
                              : details.join(' · '),
                          style: TextStyle(
                            color: _ink.withValues(alpha: 0.85),
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
                      ),

                      trailing: const Icon(Icons.chevron_right, color: _ink),

                      onTap: () {
                        context.push('/bikes/${bike.id}');
                      },
                    ),
                  ),
                );
              },
            );
          },

          loading: () =>
              const Center(child: CircularProgressIndicator(color: _gold)),

          error: (error, stack) => Center(
            child: Text(
              'Something went wrong: $error',
              style: const TextStyle(color: _parchment),
            ),
          ),
        ),
      ),

      floatingActionButton: Padding(
        padding: const EdgeInsets.only(right: 20, bottom: 20),
        child: FloatingActionButton(
          backgroundColor: _strawRed,
          foregroundColor: _gold,
          shape: const CircleBorder(side: BorderSide(color: _gold, width: 2)),
          onPressed: () {
            context.push('/bikes/add');
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
