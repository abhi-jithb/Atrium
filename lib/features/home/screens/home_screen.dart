
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../birthdays/providers/birthdays_providers.dart';
import '../../bikes/providers/bikes_providers.dart';
import '../../bikes/providers/bike_service_records_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  // Grand Line palette
  static const _deepSea = Color(0xFF071A2E);
  static const _ocean = Color(0xFF0E3A5C);
  static const _parchment = Color(0xFFF2DFB0);
  static const _ink = Color(0xFF3B2412);
  static const _strawRed = Color(0xFFC62828);
  static const _gold = Color(0xFFFFC43D);

  static const List<Map<String, String>> folders = [
    {
      'title': 'Achievements',
      'image': 'assets/characters/achievements.jpg',
      'route': '/achievements',
    },
    {
      'title': 'Bike',
      'image': 'assets/characters/bike.jpg',
      'route': '/bikes',
    },
    {
      'title': 'Birthdays',
      'image': 'assets/characters/birthdays.jpg',
      'route': '/birthdays',
    },
    {
      'title': 'Money',
      'image': 'assets/characters/money.jpg',
      'route': '/money',
    },
    {
      'title': 'Dreams',
      'image': 'assets/characters/dreams.jpg',
      'route': '/dreams',
    },
    {
      'title': 'Lessons',
      'image': 'assets/characters/lessons.jpg',
      'route': '/lessons',
    },
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final birthdaysAsync = ref.watch(birthdaysStreamProvider);
    final bikesAsync = ref.watch(bikesStreamProvider);

    final events = <_UpcomingEvent>[];

    bool isLoading =
        birthdaysAsync.isLoading || bikesAsync.isLoading;
    bool hasError =
        birthdaysAsync.hasError || bikesAsync.hasError;

    final today = _dateOnly(DateTime.now());
    final limit = today.add(const Duration(days: 30));

    // 1. Birthdays
    final birthdays =
        birthdaysAsync.asData?.value ?? const [];

    for (final birthday in birthdays) {
      final nextBirthday = _nextBirthday(
        birthday.dateOfBirth,
        today,
      );

      events.add(
        _UpcomingEvent(
          title: birthday.name,
          subtitle: 'Birthday',
          date: nextBirthday,
          icon: Icons.cake,
        ),
      );
    }

    // 2. Bike expiry dates and service reminders
    final bikes = bikesAsync.asData?.value ?? const [];

    for (final bike in bikes) {
      final bikeName = '${bike.brand} ${bike.model}'.trim();

      if (bike.insuranceExpiry != null) {
        events.add(
          _UpcomingEvent(
            title: '$bikeName Insurance',
            subtitle: 'Insurance expiry',
            date: bike.insuranceExpiry!,
            icon: Icons.security,
          ),
        );
      }

      if (bike.pucExpiry != null) {
        events.add(
          _UpcomingEvent(
            title: '$bikeName PUC',
            subtitle: 'PUC expiry',
            date: bike.pucExpiry!,
            icon: Icons.description,
          ),
        );
      }

      // Each bike has its own service-record stream.
      final serviceAsync = ref.watch(
        bikeServiceRecordsStreamProvider(bike.id),
      );

      if (serviceAsync.isLoading) {
        isLoading = true;
      }

      if (serviceAsync.hasError) {
        hasError = true;
      }

      final records =
          serviceAsync.asData?.value ?? const [];

      for (final record in records) {
        if (record.nextDueDate == null) continue;

        events.add(
          _UpcomingEvent(
            title: '$bikeName Service',
            subtitle: record.workPerformed,
            date: record.nextDueDate!,
            icon: Icons.build,
          ),
        );
      }
    }

    // 3. Keep overdue events and events within the next 30 days.
    final filteredEvents = events.where((event) {
      final date = _dateOnly(event.date);

      return !date.isAfter(limit);
    }).toList();

    // 4. Sort chronologically.
    filteredEvents.sort(
      (a, b) => a.date.compareTo(b.date),
    );

    return Scaffold(
      backgroundColor: _deepSea,
      appBar: AppBar(
        backgroundColor: _deepSea,
        foregroundColor: _parchment,
        surfaceTintColor: Colors.transparent,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.sailing, color: _gold),
            SizedBox(width: 10),
            Text(
              'Atrium',
              style: TextStyle(
                fontFamily: 'serif',
                fontWeight: FontWeight.w900,
                fontSize: 26,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(3),
          child: ColoredBox(
            color: _strawRed,
            child: SizedBox(
              width: double.infinity,
              height: 3,
            ),
          ),
        ),
      ),
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_deepSea, _ocean],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Personal Locker.',
                style: TextStyle(
                  color: _gold,
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 28),

              _heading(Icons.explore, 'Upcoming'),
              const SizedBox(height: 12),

              _buildUpcoming(
                events: filteredEvents,
                isLoading: isLoading,
                hasError: hasError,
                today: today,
              ),

              const SizedBox(height: 28),

              _heading(Icons.map, 'Your Folders'),
              const SizedBox(height: 16),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: folders.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.7,
                ),
                itemBuilder: (context, index) {
                  final folder = folders[index];

                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        folder['image']!,
                        fit: BoxFit.contain,
                        semanticLabel: folder['title'],
                        errorBuilder: (
                          context,
                          error,
                          stackTrace,
                        ) {
                          return ColoredBox(
                            color: _parchment,
                            child: Center(
                              child: Text(
                                folder['title']!,
                                style: const TextStyle(
                                  color: _ink,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      Material(
                        type: MaterialType.transparency,
                        child: InkWell(
                          splashColor:
                              _strawRed.withValues(alpha: 0.25),
                          onTap: () {
                            context.push(folder['route']!);
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUpcoming({
    required List<_UpcomingEvent> events,
    required bool isLoading,
    required bool hasError,
    required DateTime today,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _ocean,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _gold,
          width: 1.5,
        ),
      ),
      child: isLoading
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: CircularProgressIndicator(
                  color: _gold,
                ),
              ),
            )
          : hasError
              ? const Text(
                  'Unable to load upcoming events.',
                  style: TextStyle(color: _parchment),
                  textAlign: TextAlign.center,
                )
              : events.isEmpty
                  ? const Column(
                      children: [
                        Icon(
                          Icons.anchor,
                          size: 34,
                          color: _gold,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Nothing coming up',
                          style: TextStyle(
                            color: _parchment,
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        for (int i = 0; i < events.length; i++) ...[
                          _eventTile(events[i], today),
                          if (i != events.length - 1)
                            Divider(
                              color: _parchment.withValues(
                                alpha: 0.2,
                              ),
                              height: 20,
                            ),
                        ],
                      ],
                    ),
    );
  }

  Widget _eventTile(
    _UpcomingEvent event,
    DateTime today,
  ) {
    final eventDate = _dateOnly(event.date);
    final isOverdue = eventDate.isBefore(today);

    return Row(
      children: [
        Icon(
          event.icon,
          color: _gold,
          size: 25,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                event.title,
                style: const TextStyle(
                  color: _parchment,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                event.subtitle,
                style: TextStyle(
                  color: _parchment.withValues(alpha: 0.75),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              _formatDate(eventDate),
              style: const TextStyle(
                color: _parchment,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (isOverdue)
              const Text(
                'Overdue',
                style: TextStyle(
                  color: Color(0xFFFF8A80),
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _heading(IconData icon, String text) {
    return Row(
      children: [
        Icon(
          icon,
          color: _strawRed,
          size: 22,
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            color: _parchment,
            fontFamily: 'serif',
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  static DateTime _dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  static DateTime _nextBirthday(
    DateTime dateOfBirth,
    DateTime today,
  ) {
    for (int year = today.year; year <= today.year + 1; year++) {
      // Handle February 29 in non-leap years.
      final lastDayOfMonth = DateTime(
        year,
        dateOfBirth.month + 1,
        0,
      ).day;

      final day = dateOfBirth.day > lastDayOfMonth
          ? lastDayOfMonth
          : dateOfBirth.day;

      final candidate = DateTime(
        year,
        dateOfBirth.month,
        day,
      );

      if (!candidate.isBefore(today)) {
        return candidate;
      }
    }

    return DateTime(
      today.year + 1,
      dateOfBirth.month,
      dateOfBirth.day,
    );
  }

  static String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}

class _UpcomingEvent {
  final String title;
  final String subtitle;
  final DateTime date;
  final IconData icon;

  const _UpcomingEvent({
    required this.title,
    required this.subtitle,
    required this.date,
    required this.icon,
  });
}
