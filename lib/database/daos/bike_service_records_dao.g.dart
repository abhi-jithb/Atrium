// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bike_service_records_dao.dart';

// ignore_for_file: type=lint
mixin _$BikeServiceRecordsDaoMixin on DatabaseAccessor<AppDatabase> {
  $BikesTable get bikes => attachedDatabase.bikes;
  $BikeServiceRecordsTable get bikeServiceRecords =>
      attachedDatabase.bikeServiceRecords;
  BikeServiceRecordsDaoManager get managers =>
      BikeServiceRecordsDaoManager(this);
}

class BikeServiceRecordsDaoManager {
  final _$BikeServiceRecordsDaoMixin _db;
  BikeServiceRecordsDaoManager(this._db);
  $$BikesTableTableManager get bikes =>
      $$BikesTableTableManager(_db.attachedDatabase, _db.bikes);
  $$BikeServiceRecordsTableTableManager get bikeServiceRecords =>
      $$BikeServiceRecordsTableTableManager(
        _db.attachedDatabase,
        _db.bikeServiceRecords,
      );
}
