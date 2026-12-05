import '../../../database/daos/achievements_dao.dart';
import '../../../database/app_database.dart';

class AchievementsRepository {
  final AchievementsDao dao;

  AchievementsRepository(this.dao);

  Future<int> add({
    required String title,
    String? description,
    String? link,
    required DateTime date,
  }) {
    return dao.addAchievement(
      title: title,
      description: description,
      link: link,
      date: date,
    );
  }

  Stream<List<Achievement>> watchAll({
    bool descending = true,
  }) {
    return dao.watchAllAchievements(descending: descending);
  }

  Future<Achievement?> getById(int id) {
    return dao.getAchievement(id);
  }

  Future<bool> update(Achievement achievement) {
    return dao.updateAchievement(achievement);
  }

  Future<int> delete(int id) {
    return dao.deleteAchievement(id);
  }
}