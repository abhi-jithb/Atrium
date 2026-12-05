import '../../../database/app_database.dart';
import '../../../database/daos/bikes_dao.dart';

class BikesRepository {
  final BikesDao dao;

  BikesRepository(this.dao);

  Future<int> add(BikesCompanion bike) {
    return dao.addBike(bike);
  }

  Stream<List<Bike>> watchAll() {
    return dao.watchAllBikes();
  }

  Future<Bike?> getById(int id) {
    return dao.getBike(id);
  }

  Future<bool> update(Bike bike) {
    return dao.updateBike(bike);
  }

  Future<int> delete(int id) {
    return dao.deleteBike(id);
  }
}
