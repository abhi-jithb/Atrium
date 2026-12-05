
import '../../../database/app_database.dart';
import '../../../database/daos/bike_service_records_dao.dart';

class BikeServiceRecordsRepository {
  final BikeServiceRecordsDao dao;

  BikeServiceRecordsRepository(this.dao);

  Future<int> add(BikeServiceRecordsCompanion record) {
    return dao.addRecord(record);
  }

  Stream<List<BikeServiceRecord>> watchForBike(int bikeId) {
    return dao.watchRecordsForBike(bikeId);
  }

  Future<BikeServiceRecord?> getById(int id) {
    return dao.getRecord(id);
  }

  Future<bool> update(BikeServiceRecord record) {
    return dao.updateRecord(record);
  }

  Future<int> delete(int id) {
    return dao.deleteRecord(id);
  }
}
