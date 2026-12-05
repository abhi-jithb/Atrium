import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'daos/achievements_dao.dart';
import 'app_database.dart';
import '../features/achievements/data/achievements_repository.dart';

import 'daos/birthdays_dao.dart';
import '../features/birthdays/data/birthdays_repository.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();

  ref.onDispose(() {
    database.close();
  });

  return database;
});

final achievementsDaoProvider = Provider<AchievementsDao>((ref) {
  final database = ref.watch(databaseProvider);
  return database.achievementsDao;
});

final achievementsRepositoryProvider =
    Provider<AchievementsRepository>((ref) {
  final dao = ref.watch(achievementsDaoProvider);
  return AchievementsRepository(dao);
});

final birthdaysDaoProvider = Provider<BirthdaysDao>((ref) {
  final database = ref.watch(databaseProvider);
  return database.birthdaysDao;
});

final birthdaysRepositoryProvider =
    Provider<BirthdaysRepository>((ref) {
  final dao = ref.watch(birthdaysDaoProvider);
  return BirthdaysRepository(dao);
});