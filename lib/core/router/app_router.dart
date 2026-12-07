import 'package:go_router/go_router.dart';

import '../../database/app_database.dart';

import '../../features/home/screens/home_screen.dart';

import '../../features/achievements/screens/achievements_screen.dart';
import '../../features/achievements/screens/add_achievement_screen.dart';
import '../../features/achievements/screens/achievement_detail_screen.dart';

import '../../features/birthdays/screens/birthdays_screen.dart';
import '../../features/birthdays/screens/add_birthday_screen.dart';
import '../../features/birthdays/screens/birthday_detail_screen.dart';

import '../../features/bikes/screens/bikes_screen.dart';
import '../../features/bikes/screens/add_bike_screen.dart';
import '../../features/bikes/screens/bike_detail_screen.dart';
import '../../features/bikes/screens/add_service_record_screen.dart';
import '../../features/bikes/screens/bike_service_record_detail_screen.dart';
import '../../features/bikes/screens/bike_expenses_screen.dart';
import '../../features/bikes/screens/add_bike_expense_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    // Home
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),

    // Achievements
    GoRoute(
      path: '/achievements',
      builder: (context, state) => const AchievementsScreen(),
    ),
    GoRoute(
      path: '/achievements/add',
      builder: (context, state) => const AddAchievementScreen(),
    ),
    GoRoute(
      path: '/achievements/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return AchievementDetailScreen(achievementId: id);
      },
    ),
    GoRoute(
      path: '/achievements/edit/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return AddAchievementScreen(achievementId: id);
      },
    ),

    // Birthdays
    GoRoute(
      path: '/birthdays',
      builder: (context, state) => const BirthdaysScreen(),
    ),
    GoRoute(
      path: '/birthdays/add',
      builder: (context, state) => const AddBirthdayScreen(),
    ),
    GoRoute(
      path: '/birthdays/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return BirthdayDetailScreen(birthdayId: id);
      },
    ),
    GoRoute(
      path: '/birthdays/edit/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return AddBirthdayScreen(birthdayId: id);
      },
    ),

    // Bikes
    GoRoute(path: '/bikes', builder: (context, state) => const BikesScreen()),
    GoRoute(
      path: '/bikes/add',
      builder: (context, state) => const AddBikeScreen(),
    ),
    GoRoute(
      path: '/bikes/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return BikeDetailScreen(bikeId: id);
      },
    ),
    GoRoute(
      path: '/bikes/edit/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return AddBikeScreen(bikeId: id);
      },
    ),

    // Bike service history
    GoRoute(
      path: '/bikes/:id/service/add',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return AddServiceRecordScreen(bikeId: id);
      },
    ),
    GoRoute(
      path: '/bikes/:id/service/:recordId',
      builder: (context, state) {
        final bikeId = int.parse(state.pathParameters['id']!);
        final recordId = int.parse(state.pathParameters['recordId']!);

        return BikeServiceRecordDetailScreen(
          bikeId: bikeId,
          recordId: recordId,
        );
      },
    ),
    GoRoute(
      path: '/bikes/:id/service/:recordId/edit',
      builder: (context, state) {
        final bikeId = int.parse(state.pathParameters['id']!);
        final recordId = int.parse(state.pathParameters['recordId']!);

        return AddServiceRecordScreen(bikeId: bikeId, recordId: recordId);
      },
    ),

    // Bike expenses
    GoRoute(
      path: '/bikes/:id/expenses',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        final bikeName = state.uri.queryParameters['name'] ?? 'Bike';

        return BikeExpensesScreen(bikeId: id, bikeName: bikeName);
      },
    ),
    GoRoute(
      path: '/bikes/:id/expenses/add',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return AddBikeExpenseScreen(bikeId: id);
      },
    ),
    GoRoute(
      path: '/bikes/:id/expenses/:expenseId/edit',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        final expense = state.extra;

        if (expense is! BikeExpense) {
          throw StateError(
            'An expense record is required to open the edit screen.',
          );
        }

        return AddBikeExpenseScreen(bikeId: id, expense: expense);
      },
    ),
  ],
);
