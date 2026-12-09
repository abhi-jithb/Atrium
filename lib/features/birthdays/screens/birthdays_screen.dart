import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/birthdays_providers.dart';
import '../../../core/utils/birthday_calculator.dart';

// Grand Line colour palette.
const _deepSea = Color(0xFF071A2E);
const _ocean = Color(0xFF0E3A5C);
const _parchment = Color(0xFFF2DFB0);
const _ink = Color(0xFF3B2412);
const _strawRed = Color(0xFFC62828);
const _gold = Color(0xFFFFC43D);

class BirthdaysScreen extends ConsumerStatefulWidget {
  const BirthdaysScreen({super.key});

  @override
  ConsumerState<BirthdaysScreen> createState() => _BirthdaysScreenState();
}

class _BirthdaysScreenState extends ConsumerState<BirthdaysScreen> {
  String _selectedCategory = 'all';

  @override
  Widget build(BuildContext context) {
    final birthdays = ref.watch(birthdaysStreamProvider);

    return Scaffold(
      backgroundColor: _deepSea,

      appBar: AppBar(
        backgroundColor: _deepSea,
        foregroundColor: _parchment,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Birthdays',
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

        child: birthdays.when(
          data: (people) {
            // Filter birthdays by category.
            final filteredPeople = _selectedCategory == 'all'
                ? people
                : people
                      .where((person) => person.category == _selectedCategory)
                      .toList();

            // Sort by the next upcoming birthday.
            final today = DateTime.now();
            final sortedPeople = [...filteredPeople];

            sortedPeople.sort((a, b) {
              final dateA = BirthdayCalculator.nextBirthday(
                a.dateOfBirth,
                today,
              );

              final dateB = BirthdayCalculator.nextBirthday(
                b.dateOfBirth,
                today,
              );

              return dateA.compareTo(dateB);
            });

            return Column(
              children: [
                // Category filters.
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      _buildFilterChip('All', 'all'),
                      _buildFilterChip('Family', 'family'),
                      _buildFilterChip('Friends', 'friends'),
                      _buildFilterChip('Favourites', 'favourites'),
                    ],
                  ),
                ),

                // Empty state or birthday list.
                Expanded(
                  child: sortedPeople.isEmpty
                      ? _buildEmptyState(people.isEmpty)
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: sortedPeople.length,
                          itemBuilder: (context, index) {
                            final person = sortedPeople[index];

                            final nextBirthday =
                                BirthdayCalculator.nextBirthday(
                                  person.dateOfBirth,
                                  today,
                                );

                            final daysRemaining =
                                BirthdayCalculator.daysUntilBirthday(
                                  person.dateOfBirth,
                                  today,
                                );

                            final age = BirthdayCalculator.ageOnNextBirthday(
                              person.dateOfBirth,
                              today,
                            );

                            final categoryLabel = switch (person.category) {
                              'family' => 'Family',
                              'friends' => 'Friends',
                              'favourites' => 'Favourites',
                              _ => 'Unclassified',
                            };

                            final birthdayDetails = daysRemaining == 0
                                ? 'Today! · Turning $age'
                                : '${nextBirthday.day}/${nextBirthday.month}'
                                      ' · In $daysRemaining days'
                                      ' · Turning $age';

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
                                    child: Icon(
                                      Icons.cake_outlined,
                                      color: _gold,
                                    ),
                                  ),

                                  title: Text(
                                    person.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: _ink,
                                      fontFamily: 'serif',
                                      fontSize: 17,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),

                                  subtitle: Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          categoryLabel,
                                          style: TextStyle(
                                            color: _ink.withValues(alpha: 0.75),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          birthdayDetails,
                                          style: const TextStyle(
                                            color: _strawRed,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  trailing: const Icon(
                                    Icons.chevron_right,
                                    color: _ink,
                                  ),

                                  onTap: () {
                                    context.push('/birthdays/${person.id}');
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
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
            context.push('/birthdays/add');
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget _buildEmptyState(bool hasNoBirthdays) {
    final message = hasNoBirthdays
        ? 'No birthdays yet'
        : 'No $_selectedCategory birthdays';

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.cake_outlined, size: 48, color: _gold),
          const SizedBox(height: 12),
          Text(
            message,
            style: const TextStyle(
              color: _parchment,
              fontFamily: 'serif',
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Add people you want to remember.',
            style: TextStyle(color: _parchment),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String category) {
    final isSelected = _selectedCategory == category;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        showCheckmark: false,
        backgroundColor: _ocean,
        selectedColor: _strawRed,
        side: BorderSide(
          color: isSelected ? _gold : _parchment.withValues(alpha: 0.4),
          width: isSelected ? 1.5 : 1,
        ),
        labelStyle: TextStyle(
          color: isSelected ? _gold : _parchment,
          fontWeight: FontWeight.w600,
        ),
        onSelected: (_) {
          setState(() {
            _selectedCategory = category;
          });
        },
      ),
    );
  }
}
