import 'package:drift/drift.dart';

class Birthdays extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text()();

  DateTimeColumn get dateOfBirth => dateTime()();

  TextColumn get phone => text().nullable()();

  TextColumn get category => text().nullable()();

  TextColumn get notes => text().nullable()();

  BoolColumn get birthdayReminder =>
      boolean().withDefault(const Constant(true))();

  BoolColumn get dayBeforeReminder =>
      boolean().withDefault(const Constant(false))();
}
