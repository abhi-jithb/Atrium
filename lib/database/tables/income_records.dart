import 'package:drift/drift.dart';

class IncomeRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  // savings, stipend or salary
  TextColumn get type => text()();

  // Example: Internship @ Company X
  TextColumn get title => text()();

  // Stored in paise
  IntColumn get amountPaise => integer()();

  DateTimeColumn get date => dateTime()();
}
