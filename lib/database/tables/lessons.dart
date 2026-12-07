import 'package:drift/drift.dart';

class Lessons extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get title => text()();

  TextColumn get content => text()();

  DateTimeColumn get date => dateTime()();
}
