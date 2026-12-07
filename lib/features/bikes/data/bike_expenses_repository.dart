import '../../../database/app_database.dart';
import '../../../database/daos/bike_expenses_dao.dart';

class BikeExpensesRepository {
  final BikeExpensesDao _dao;

  BikeExpensesRepository(this._dao);

  Future<int> add(BikeExpensesCompanion expense) {
    return _dao.addExpense(expense);
  }

  Stream<List<BikeExpense>> watchForBike(int bikeId) {
    return _dao.watchExpensesForBike(bikeId);
  }

  Future<BikeExpense?> getById(int id) {
    return _dao.getExpense(id);
  }

  Future<bool> update(BikeExpense expense) {
    return _dao.updateExpense(expense);
  }

  Future<int> delete(int id) {
    return _dao.deleteExpense(id);
  }

  Future<double> getTotal(int bikeId) {
    return _dao.getTotalExpensesForBike(bikeId);
  }
}
