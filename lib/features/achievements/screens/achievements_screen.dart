import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/achievements_providers.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/text_preview_formatter.dart';

// Grand Line colour palette.
const _deepSea = Color(0xFF071A2E);
const _ocean = Color(0xFF0E3A5C);
const _parchment = Color(0xFFF2DFB0);
const _ink = Color(0xFF3B2412);
const _strawRed = Color(0xFFC62828);
const _gold = Color(0xFFFFC43D);

class AchievementsScreen extends ConsumerStatefulWidget {
  const AchievementsScreen({super.key});

  @override
  ConsumerState<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends ConsumerState<AchievementsScreen> {
  bool _descending = true;

  @override
  Widget build(BuildContext context) {
    final achievements = ref.watch(achievementsStreamProvider(_descending));

    return Scaffold(
      backgroundColor: _deepSea,

      appBar: AppBar(
        backgroundColor: _deepSea,
        foregroundColor: _parchment,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Achievements',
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
        actions: [
          PopupMenuButton<bool>(
            icon: const Icon(Icons.sort),
            tooltip: 'Sort by date',
            color: _parchment,
            initialValue: _descending,
            onSelected: (value) {
              setState(() {
                _descending = value;
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: true,
                child: Text('Newest first', style: TextStyle(color: _ink)),
              ),
              PopupMenuItem(
                value: false,
                child: Text('Oldest first', style: TextStyle(color: _ink)),
              ),
            ],
          ),
        ],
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
        child: achievements.when(
          data: (items) {
            if (items.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.emoji_events_outlined, size: 48, color: _gold),
                    SizedBox(height: 12),
                    Text(
                      'No achievements yet',
                      style: TextStyle(color: _parchment),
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
                      splashColor: _strawRed.withValues(alpha: 0.2),
                      onTap: () {
                        context.push('/achievements/${achievement.id}');
                      },
                      leading: const Icon(
                        Icons.emoji_events_outlined,
                        color: _ink,
                      ),
                      title: Text(
                        achievement.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _ink,
                          fontFamily: 'serif',
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (achievement.description != null &&
                              achievement.description!.trim().isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              TextPreviewFormatter.normalize(
                                achievement.description!,
                              ),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: _ink.withValues(alpha: 0.85),
                                fontSize: 14,
                                height: 1.4,
                              ),
                            ),
                          ],
                          const SizedBox(height: 8),
                          Text(
                            AppDateFormatter.formatDate(achievement.date),
                            style: const TextStyle(
                              color: _strawRed,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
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
            context.push('/achievements/add');
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
