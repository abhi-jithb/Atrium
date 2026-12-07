import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'daos/achievements_dao.dart';
import 'daos/birthdays_dao.dart';
import 'daos/bikes_dao.dart';
import 'daos/bike_service_records_dao.dart';
import 'daos/bike_expenses_dao.dart';
import 'daos/lessons_dao.dart';

import 'tables/achievements.dart';
import 'tables/birthdays.dart';
import 'tables/bikes.dart';
import 'tables/bike_service_records.dart';
import 'tables/bike_expenses.dart';
import 'tables/lessons.dart';

import 'daos/income_records_dao.dart';
import 'daos/spending_entries_dao.dart';

import 'tables/income_records.dart';
import 'tables/spending_entries.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Achievements,
    Birthdays,
    Bikes,
    BikeServiceRecords,
    BikeExpenses,
    Lessons,
    IncomeRecords,
    SpendingEntries,
  ],
  daos: [
    AchievementsDao,
    BirthdaysDao,
    BikesDao,
    BikeServiceRecordsDao,
    BikeExpensesDao,
    LessonsDao,
    IncomeRecordsDao,
    SpendingEntriesDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 9;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (m) async {
        await m.createAll();
      },
      onUpgrade: (m, from, to) async {
        if (from < 2) {
          await m.createTable(birthdays);
        }

        if (from < 3) {
          await m.addColumn(birthdays, birthdays.category);
        }

        if (from < 4) {
          await m.createTable(bikes);
        }

        if (from < 5) {
          await m.createTable(bikeServiceRecords);
        }

        if (from < 6) {
          await m.addColumn(bikes, bikes.pucExpiry);
        }

        if (from < 7) {
          await m.createTable(bikeExpenses);
        }

        if (from < 8) {
          await m.createTable(lessons);
        }

        if (from < 9) {
          await m.createTable(incomeRecords);
          await m.createTable(spendingEntries);
        }
      },
    );
  }
}

QueryExecutor _openConnection() {
  return driftDatabase(
    name: 'personal_locker',
    native: DriftNativeOptions(
      databaseDirectory: getApplicationSupportDirectory,
    ),
  );
}
