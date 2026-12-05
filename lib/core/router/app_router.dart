import 'package:go_router/go_router.dart';

import '../../features/home/screens/home_screen.dart';
import '../../features/achievements/screens/achievements_screen.dart';
import '../../features/achievements/screens/add_achievement_screen.dart';
import '../../features/achievements/screens/achievement_detail_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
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

        return AchievementDetailScreen(
          achievementId: id,
        );
      },
    ),
    GoRoute(
      path: '/achievements/edit/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
    
        return AddAchievementScreen(
          achievementId: id,
        );
      },
    ),
  ],
);