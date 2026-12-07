import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/bike_expenses.dart';

part 'bike_expenses_dao.g.dart';

@DriftAccessor(tables: [BikeExpenses])
class BikeExpensesDao extends DatabaseAccessor<AppDatabase>
    with _$BikeExpensesDaoMixin {
  BikeExpensesDao(super.db);

  Future<int> addExpense(BikeExpensesCompanion expense) {
    return into(bikeExpenses).insert(expense);
  }

  Stream<List<BikeExpense>> watchExpensesForBike(int bikeId) {
    return (select(bikeExpenses)
          ..where((expense) => expense.bikeId.equals(bikeId))
          ..orderBy([(expense) => OrderingTerm.desc(expense.expenseDate)]))
        .watch();
  }

  Future<BikeExpense?> getExpense(int id) {
    return (select(
      bikeExpenses,
    )..where((expense) => expense.id.equals(id))).getSingleOrNull();
  }

  Future<bool> updateExpense(BikeExpense expense) {
    return update(bikeExpenses).replace(expense);
  }

  Future<int> deleteExpense(int id) {
    return (delete(
      bikeExpenses,
    )..where((expense) => expense.id.equals(id))).go();
  }

  Future<double> getTotalExpensesForBike(int bikeId) async {
    final amount = bikeExpenses.amount.sum();

    final query = selectOnly(bikeExpenses)
      ..addColumns([amount])
      ..where(bikeExpenses.bikeId.equals(bikeId));

    final result = await query.getSingle();

    return result.read(amount) ?? 0.0;
  }
}
