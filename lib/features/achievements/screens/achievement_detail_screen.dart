
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/achievements_providers.dart';
import '../../../database/database_provider.dart';

class AchievementDetailScreen extends ConsumerWidget {
  final int achievementId;

  const AchievementDetailScreen({
    super.key,
    required this.achievementId,
  });

Future<void> _deleteAchievement(BuildContext context, WidgetRef ref) async {
  final confirm = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Delete achievement?'),
      content: const Text(
        'This achievement will be permanently deleted. This action cannot be undone.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: const Text(
            'Delete',
            style: TextStyle(color: Colors.red),
          ),
        ),
      ],
    ),
  );

  if (confirm != true) return;

  try {
    await ref.read(achievementsRepositoryProvider).delete(achievementId);

    ref.invalidate(achievementsStreamProvider);
    ref.invalidate(achievementDetailProvider(achievementId));

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Achievement deleted')),
    );

    context.pop();
  } catch (error) {
    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Failed to delete: $error')),
    );
  }
}

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final achievement = ref.watch(
      achievementDetailProvider(achievementId),
    );

    return Scaffold(
      appBar: AppBar(
      title: const Text('Achievement Details'),
      actions: [
        IconButton(
          icon: const Icon(Icons.edit_outlined),
          tooltip: 'Edit achievement',
          onPressed: () {
            context.push('/achievements/edit/$achievementId');
          },
        ),
        IconButton(
          icon: const Icon(Icons.delete_outline),
          tooltip: 'Delete achievement',
          onPressed: () => _deleteAchievement(context, ref),
        ),
      ],
    ),
      body: achievement.when(
        data: (item) {
          if (item == null) {
            return const Center(
              child: Text('Achievement not found'),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),

                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${item.date.toLocal().day}/'
                      '${item.date.toLocal().month}/'
                      '${item.date.toLocal().year}',
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                const Text(
                  'Description',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),

                Text(
                  item.description?.trim().isNotEmpty == true
                      ? item.description!
                      : 'No description added.',
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.6,
                  ),
                ),

                if (item.link?.trim().isNotEmpty == true) ...[
                  const SizedBox(height: 28),
                  const Text(
                    'Link',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SelectableText(item.link!),
                ],
              ],
            ),
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Text('Something went wrong: $error'),
        ),
      ),
    );
  }
}
