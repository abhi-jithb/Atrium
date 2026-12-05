import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/bikes.dart';

part 'bikes_dao.g.dart';

@DriftAccessor(tables: [Bikes])
class BikesDao extends DatabaseAccessor<AppDatabase>
    with _$BikesDaoMixin {
  BikesDao(super.db);

  Future<int> addBike(BikesCompanion bike) {
    return into(bikes).insert(bike);
  }

  Stream<List<Bike>> watchAllBikes() {
    return select(bikes).watch();
  }

  Future<Bike?> getBike(int id) {
    return (select(bikes)..where((b) => b.id.equals(id)))
        .getSingleOrNull();
  }

  Future<bool> updateBike(Bike bike) {
    return update(bikes).replace(bike);
  }

  Future<int> deleteBike(int id) {
    return (delete(bikes)..where((b) => b.id.equals(id))).go();
  }
}