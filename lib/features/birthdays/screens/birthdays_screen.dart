import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/birthdays_providers.dart';
import '../../../core/utils/birthday_calculator.dart';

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
      appBar: AppBar(title: const Text('Birthdays')),
      body: birthdays.when(
        data: (people) {
          // Filter birthdays by category.
          final filteredPeople = _selectedCategory == 'all'
              ? people
              : people
                    .where((person) => person.category == _selectedCategory)
                    .toList();

          // Sort by the next upcoming birthday.
          final sortedPeople = [...filteredPeople];
          final today = DateTime.now();

          sortedPeople.sort((a, b) {
            final dateA = BirthdayCalculator.nextBirthday(a.dateOfBirth, today);

            final dateB = BirthdayCalculator.nextBirthday(b.dateOfBirth, today);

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
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.cake_outlined,
                              size: 48,
                              color: Colors.grey,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              people.isEmpty
                                  ? 'No birthdays yet'
                                  : 'No ${_selectedCategory == 'all' ? '' : _selectedCategory} birthdays',
                              style: const TextStyle(fontSize: 18),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Add people you want to remember.',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: sortedPeople.length,
                        itemBuilder: (context, index) {
                          final person = sortedPeople[index];

                          final nextBirthday = BirthdayCalculator.nextBirthday(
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

                          final categoryLabel = person.category == 'family'
                              ? 'Family'
                              : person.category == 'friends'
                              ? 'Friends'
                              : person.category == 'favourites'
                              ? 'Favourites'
                              : 'Unclassified';

                          return Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              leading: const CircleAvatar(
                                child: Icon(Icons.cake_outlined),
                              ),
                              title: Text(person.name),
                              subtitle: Text(
                                '$categoryLabel · '
                                '${daysRemaining == 0 ? 'Today! · Turning $age' : '${nextBirthday.day}/${nextBirthday.month} · '
                                          'In $daysRemaining days · Turning $age'}',
                              ),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () {
                                context.push('/birthdays/${person.id}');
                              },
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) =>
            Center(child: Text('Something went wrong: $error')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/birthdays/add');
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildFilterChip(String label, String category) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: _selectedCategory == category,
        onSelected: (_) {
          setState(() {
            _selectedCategory = category;
          });
        },
      ),
    );
  }
}
