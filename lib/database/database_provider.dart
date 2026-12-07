import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app_database.dart';

import 'daos/achievements_dao.dart';
import '../features/achievements/data/achievements_repository.dart';

import 'daos/birthdays_dao.dart';
import '../features/birthdays/data/birthdays_repository.dart';

import 'daos/bikes_dao.dart';
import '../features/bikes/data/bikes_repository.dart';

import 'daos/bike_service_records_dao.dart';
import '../features/bikes/data/bike_service_records_repository.dart';

import 'daos/lessons_dao.dart';
import '../features/lessons/data/lessons_repository.dart';

import 'daos/income_records_dao.dart';
import 'daos/spending_entries_dao.dart';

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

final achievementsRepositoryProvider = Provider<AchievementsRepository>((ref) {
  final dao = ref.watch(achievementsDaoProvider);
  return AchievementsRepository(dao);
});

final birthdaysDaoProvider = Provider<BirthdaysDao>((ref) {
  final database = ref.watch(databaseProvider);
  return database.birthdaysDao;
});

final birthdaysRepositoryProvider = Provider<BirthdaysRepository>((ref) {
  final dao = ref.watch(birthdaysDaoProvider);
  return BirthdaysRepository(dao);
});

final bikesDaoProvider = Provider<BikesDao>((ref) {
  final database = ref.watch(databaseProvider);
  return database.bikesDao;
});

final bikesRepositoryProvider = Provider<BikesRepository>((ref) {
  final dao = ref.watch(bikesDaoProvider);
  return BikesRepository(dao);
});

final bikeServiceRecordsDaoProvider = Provider<BikeServiceRecordsDao>((ref) {
  final database = ref.watch(databaseProvider);
  return database.bikeServiceRecordsDao;
});

final bikeServiceRecordsRepositoryProvider =
    Provider<BikeServiceRecordsRepository>((ref) {
      final dao = ref.watch(bikeServiceRecordsDaoProvider);
      return BikeServiceRecordsRepository(dao);
    });

final lessonsDaoProvider = Provider<LessonsDao>((ref) {
  final database = ref.watch(databaseProvider);
  return database.lessonsDao;
});

final lessonsRepositoryProvider = Provider<LessonsRepository>((ref) {
  final dao = ref.watch(lessonsDaoProvider);
  return LessonsRepository(dao);
});

final incomeRecordsDaoProvider = Provider<IncomeRecordsDao>((ref) {
  return ref.watch(databaseProvider).incomeRecordsDao;
});

final spendingEntriesDaoProvider = Provider<SpendingEntriesDao>((ref) {
  return ref.watch(databaseProvider).spendingEntriesDao;
});
