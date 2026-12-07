import 'package:drift/drift.dart';

import 'income_records.dart';

class SpendingEntries extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get incomeId =>
      integer().references(IncomeRecords, #id, onDelete: KeyAction.cascade)();

  TextColumn get description => text()();

  // Stored in paise
  IntColumn get amountPaise => integer()();
}
