import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/lessons.dart';

part 'lessons_dao.g.dart';

@DriftAccessor(tables: [Lessons])
class LessonsDao extends DatabaseAccessor<AppDatabase> with _$LessonsDaoMixin {
  LessonsDao(super.db);

  Future<int> addLesson({
    required String title,
    required String content,
    required DateTime date,
  }) {
    return into(lessons).insert(
      LessonsCompanion.insert(title: title, content: content, date: date),
    );
  }

  Stream<List<Lesson>> watchAllLessons({bool descending = true}) {
    return (select(lessons)..orderBy([
          (table) => OrderingTerm(
            expression: table.date,
            mode: descending ? OrderingMode.desc : OrderingMode.asc,
          ),
        ]))
        .watch();
  }

  Future<Lesson?> getLesson(int id) {
    return (select(
      lessons,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
  }

  Future<bool> updateLesson(Lesson lesson) {
    return update(lessons).replace(lesson);
  }

  Future<int> deleteLesson(int id) {
    return (delete(lessons)..where((table) => table.id.equals(id))).go();
  }
}
