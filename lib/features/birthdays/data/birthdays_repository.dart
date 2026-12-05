import '../../../database/app_database.dart';
import '../../../database/daos/birthdays_dao.dart';

class BirthdaysRepository {
  final BirthdaysDao _dao;

  BirthdaysRepository(this._dao);

  Future<int> add({
    required String name,
    required DateTime dateOfBirth,
    String? phone,
    String? category,
    String? notes,
    bool birthdayReminder = true,
    bool dayBeforeReminder = false,
  }) {
    return _dao.addBirthday(
      name: name,
      dateOfBirth: dateOfBirth,
      phone: phone,
      category: category,
      notes: notes,
      birthdayReminder: birthdayReminder,
      dayBeforeReminder: dayBeforeReminder,
    );
  }

  Stream<List<Birthday>> watchAll() {
    return _dao.watchAllBirthdays();
  }

  Future<Birthday?> getById(int id) {
    return _dao.getBirthday(id);
  }

  Future<bool> update(Birthday birthday) {
    return _dao.updateBirthday(birthday);
  }

  Future<int> delete(int id) {
    return _dao.deleteBirthday(id);
  }
}
