
import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/bike_service_records.dart';

part 'bike_service_records_dao.g.dart';

@DriftAccessor(tables: [BikeServiceRecords])
class BikeServiceRecordsDao extends DatabaseAccessor<AppDatabase>
    with _$BikeServiceRecordsDaoMixin {
  BikeServiceRecordsDao(super.db);

  Future<int> addRecord(BikeServiceRecordsCompanion record) {
    return into(bikeServiceRecords).insert(record);
  }

  Stream<List<BikeServiceRecord>> watchRecordsForBike(int bikeId) {
    return (select(bikeServiceRecords)
          ..where((record) => record.bikeId.equals(bikeId))
          ..orderBy([
            (record) => OrderingTerm.desc(record.serviceDate),
          ]))
        .watch();
  }

  Future<BikeServiceRecord?> getRecord(int id) {
    return (select(bikeServiceRecords)
          ..where((record) => record.id.equals(id)))
        .getSingleOrNull();
  }

  Future<bool> updateRecord(BikeServiceRecord record) {
    return update(bikeServiceRecords).replace(record);
  }

  Future<int> deleteRecord(int id) {
    return (delete(bikeServiceRecords)
          ..where((record) => record.id.equals(id)))
        .go();
  }
}
