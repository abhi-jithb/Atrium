import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/lessons_providers.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/text_preview_formatter.dart';

// Grand Line palette (same as the home screen)
const _deepSea = Color(0xFF071A2E);
const _ocean = Color(0xFF0E3A5C);
const _parchment = Color(0xFFF2DFB0);
const _ink = Color(0xFF3B2412);
const _strawRed = Color(0xFFC62828);
const _gold = Color(0xFFFFC43D);

class LessonsScreen extends ConsumerStatefulWidget {
  const LessonsScreen({super.key});

  @override
  ConsumerState<LessonsScreen> createState() => _LessonsScreenState();
}

class _LessonsScreenState extends ConsumerState<LessonsScreen> {
  bool _descending = true;

  @override
  Widget build(BuildContext context) {
    final lessons = ref.watch(lessonsStreamProvider(_descending));

    return Scaffold(
      backgroundColor: _deepSea,
      appBar: AppBar(
        backgroundColor: _deepSea,
        foregroundColor: _parchment,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Lessons',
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
        child: lessons.when(
          data: (items) {
            if (items.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.menu_book_outlined, size: 48, color: _gold),
                    SizedBox(height: 12),
                    Text(
                      'No lessons recorded yet',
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
                final lesson = items[index];

                // Parchment scroll card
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
                        context.push('/lessons/${lesson.id}');
                      },
                      leading: const Icon(
                        Icons.menu_book_outlined,
                        color: _ink,
                      ),
                      title: Text(
                        lesson.title,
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
                          const SizedBox(height: 6),
                          Text(
                            TextPreviewFormatter.normalize(lesson.content),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: _ink.withValues(alpha: 0.85),
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            AppDateFormatter.formatDate(lesson.date),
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
            context.push('/lessons/add');
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}