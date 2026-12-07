import 'package:drift/drift.dart';

class Bikes extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get brand => text()();

  TextColumn get model => text()();

  TextColumn get color => text().nullable()();

  IntColumn get manufacturingYear => integer().nullable()();

  TextColumn get registrationNumber => text().nullable()();

  DateTimeColumn get purchaseDate => dateTime().nullable()();

  DateTimeColumn get insuranceExpiry => dateTime().nullable()();

  DateTimeColumn get pucExpiry => dateTime().nullable()();
}
