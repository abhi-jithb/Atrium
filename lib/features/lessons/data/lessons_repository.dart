import '../../../database/app_database.dart';
import '../../../database/daos/lessons_dao.dart';

class LessonsRepository {
  final LessonsDao dao;

  LessonsRepository(this.dao);

  Future<int> add({
    required String title,
    required String content,
    required DateTime date,
  }) {
    return dao.addLesson(title: title, content: content, date: date);
  }

  Stream<List<Lesson>> watchAll({bool descending = true}) {
    return dao.watchAllLessons(descending: descending);
  }

  Future<Lesson?> getById(int id) {
    return dao.getLesson(id);
  }

  Future<bool> update(Lesson lesson) {
    return dao.updateLesson(lesson);
  }

  Future<int> delete(int id) {
    return dao.deleteLesson(id);
  }
}
