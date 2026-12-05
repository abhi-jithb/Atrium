import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'daos/achievements_dao.dart';
import 'daos/birthdays_dao.dart';

import 'tables/achievements.dart';
import 'tables/birthdays.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Achievements, Birthdays],
  daos: [AchievementsDao, BirthdaysDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 3;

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