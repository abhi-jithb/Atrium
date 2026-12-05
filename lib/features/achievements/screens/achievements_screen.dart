import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/achievements_providers.dart';

class AchievementsScreen extends ConsumerStatefulWidget {
  const AchievementsScreen({super.key});

  @override
  ConsumerState<AchievementsScreen> createState() =>
      _AchievementsScreenState();
}

class _AchievementsScreenState
    extends ConsumerState<AchievementsScreen> {
      bool _descending = true;

  @override
  Widget build(BuildContext context) {
    final achievements = ref.watch(
      achievementsStreamProvider(_descending),
    );

    return Scaffold(
      appBar: AppBar(
      title: const Text('Achievements'),
      actions: [
        PopupMenuButton<bool>(
          icon: const Icon(Icons.sort),
          tooltip: 'Sort by date',
          initialValue: _descending,
          onSelected: (value) {
            setState(() {
              _descending = value;
            });
          },
          itemBuilder: (context) => const [
            PopupMenuItem(
              value: true,
              child: Text('Newest first'),
            ),
            PopupMenuItem(
              value: false,
              child: Text('Oldest first'),
            ),
          ],
        ),
      ],
    ),
      body: achievements.when(
        data: (items) {
          if (items.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.emoji_events_outlined,
                    size: 48,
                    color: Color(0x669E9E9E),
                    
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No achievements yet',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final achievement = items[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  onTap: () {
                    context.push('/achievements/${achievement.id}');
                  },
                  leading: const Icon(Icons.emoji_events_outlined),
                  title: Text(
                    achievement.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (achievement.description != null &&
                          achievement.description!.trim().isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          achievement.description!
                              .replaceAll(RegExp(r'\s+'), ' ')
                              .trim(),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.4,
                          ),
                        ),
                      ],
                      const SizedBox(height: 8),
                      Text(
                        '${achievement.date.toLocal().day}/'
                        '${achievement.date.toLocal().month}/'
                        '${achievement.date.toLocal().year}',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Text('Something went wrong: $error'),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(
        right: 20,
        bottom: 20,
        ),
        child: FloatingActionButton(
        onPressed: () {
          context.push('/achievements/add');
        },
        child: const Icon(Icons.add),
      ),
    ),
    );
  }
}
