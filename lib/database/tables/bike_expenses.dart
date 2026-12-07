import 'package:drift/drift.dart';
import 'bikes.dart';

class BikeExpenses extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get bikeId =>
      integer().references(Bikes, #id, onDelete: KeyAction.cascade)();

  TextColumn get category => text()();

  TextColumn get description => text()();

  RealColumn get amount => real()();

  DateTimeColumn get expenseDate => dateTime()();

  IntColumn get odometerReading => integer().nullable()();

  TextColumn get notes => text().nullable()();
}
