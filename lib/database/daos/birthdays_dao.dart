import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/birthdays.dart';

part 'birthdays_dao.g.dart';

@DriftAccessor(tables: [Birthdays])
class BirthdaysDao extends DatabaseAccessor<AppDatabase>
    with _$BirthdaysDaoMixin {
  BirthdaysDao(super.db);

  // Add a birthday
  Future<int> addBirthday({
    required String name,
    required DateTime dateOfBirth,
    String? phone,
    String? category,
    String? notes,
    bool birthdayReminder = true,
    bool dayBeforeReminder = false,
  }) {
    return into(birthdays).insert(
      BirthdaysCompanion.insert(
        name: name,
        dateOfBirth: dateOfBirth,
        phone: Value(phone),
        category: Value(category),
        notes: Value(notes),
        birthdayReminder: Value(birthdayReminder),
        dayBeforeReminder: Value(dayBeforeReminder),
      ),
    );
  }

  // Watch all birthdays
  Stream<List<Birthday>> watchAllBirthdays() {
    return (select(
      birthdays,
    )..orderBy([(b) => OrderingTerm.asc(b.name)])).watch();
  }

  // Get one birthday by ID
  Future<Birthday?> getBirthday(int id) {
    return (select(birthdays)..where((b) => b.id.equals(id))).getSingleOrNull();
  }

  // Update a birthday
  Future<bool> updateBirthday(Birthday birthday) {
    return update(birthdays).replace(birthday);
  }

  // Delete a birthday
  Future<int> deleteBirthday(int id) {
    return (delete(birthdays)..where((b) => b.id.equals(id))).go();
  }
}
