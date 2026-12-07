// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'income_records_dao.dart';

// ignore_for_file: type=lint
mixin _$IncomeRecordsDaoMixin on DatabaseAccessor<AppDatabase> {
  $IncomeRecordsTable get incomeRecords => attachedDatabase.incomeRecords;
  IncomeRecordsDaoManager get managers => IncomeRecordsDaoManager(this);
}

class IncomeRecordsDaoManager {
  final _$IncomeRecordsDaoMixin _db;
  IncomeRecordsDaoManager(this._db);
  $$IncomeRecordsTableTableManager get incomeRecords =>
      $$IncomeRecordsTableTableManager(_db.attachedDatabase, _db.incomeRecords);
}
