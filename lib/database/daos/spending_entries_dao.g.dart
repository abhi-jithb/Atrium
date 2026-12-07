// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spending_entries_dao.dart';

// ignore_for_file: type=lint
mixin _$SpendingEntriesDaoMixin on DatabaseAccessor<AppDatabase> {
  $IncomeRecordsTable get incomeRecords => attachedDatabase.incomeRecords;
  $SpendingEntriesTable get spendingEntries => attachedDatabase.spendingEntries;
  SpendingEntriesDaoManager get managers => SpendingEntriesDaoManager(this);
}

class SpendingEntriesDaoManager {
  final _$SpendingEntriesDaoMixin _db;
  SpendingEntriesDaoManager(this._db);
  $$IncomeRecordsTableTableManager get incomeRecords =>
      $$IncomeRecordsTableTableManager(_db.attachedDatabase, _db.incomeRecords);
  $$SpendingEntriesTableTableManager get spendingEntries =>
      $$SpendingEntriesTableTableManager(
        _db.attachedDatabase,
        _db.spendingEntries,
      );
}
