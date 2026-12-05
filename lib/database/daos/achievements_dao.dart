import 'package:drift/drift.dart';
import '../tables/achievements.dart';

import '../app_database.dart';

part 'achievements_dao.g.dart';

@DriftAccessor(tables: [Achievements])
class AchievementsDao extends DatabaseAccessor<AppDatabase>
    with _$AchievementsDaoMixin {
  AchievementsDao(super.db);

  // Add achievement
  Future<int> addAchievement({
    required String title,
    String? description,
    String? link,
    required DateTime date,
  }) {
    return into(achievements).insert(
      AchievementsCompanion.insert(
        title: title,
        description: Value(description),
        link: Value(link),
        date: date,
      ),
    );
  }

  // Get all achievements
  Stream<List<Achievement>> watchAllAchievements({
    bool descending = true,
  }) {
    return (select(achievements)
          ..orderBy([
            (table) => OrderingTerm(
                  expression: table.date,
                  mode: descending
                      ? OrderingMode.desc
                      : OrderingMode.asc,
                ),
          ]))
        .watch();
  }

  // Get one achievement
  Future<Achievement?> getAchievement(int id) {
    return (select(achievements)
          ..where((table) => table.id.equals(id)))
        .getSingleOrNull();
  }

  // Update achievement
  Future<bool> updateAchievement(Achievement achievement) {
    return update(achievements).replace(achievement);
  }

  // Delete achievement
  Future<int> deleteAchievement(int id) {
    return (delete(achievements)
          ..where((table) => table.id.equals(id)))
        .go();
  }
}