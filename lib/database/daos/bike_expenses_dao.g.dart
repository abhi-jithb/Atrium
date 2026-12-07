// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bike_expenses_dao.dart';

// ignore_for_file: type=lint
mixin _$BikeExpensesDaoMixin on DatabaseAccessor<AppDatabase> {
  $BikesTable get bikes => attachedDatabase.bikes;
  $BikeExpensesTable get bikeExpenses => attachedDatabase.bikeExpenses;
  BikeExpensesDaoManager get managers => BikeExpensesDaoManager(this);
}

class BikeExpensesDaoManager {
  final _$BikeExpensesDaoMixin _db;
  BikeExpensesDaoManager(this._db);
  $$BikesTableTableManager get bikes =>
      $$BikesTableTableManager(_db.attachedDatabase, _db.bikes);
  $$BikeExpensesTableTableManager get bikeExpenses =>
      $$BikeExpensesTableTableManager(_db.attachedDatabase, _db.bikeExpenses);
}
