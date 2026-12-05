
import 'package:drift/drift.dart';

import 'bikes.dart';

class BikeServiceRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get bikeId => integer().references(
        Bikes,
        #id,
        onDelete: KeyAction.cascade,
      )();

  TextColumn get workPerformed => text()();

  DateTimeColumn get serviceDate => dateTime()();

  IntColumn get odometerReading => integer().nullable()();

  RealColumn get amount => real().nullable()();

  DateTimeColumn get nextDueDate => dateTime().nullable()();

  TextColumn get notes => text().nullable()();
}
