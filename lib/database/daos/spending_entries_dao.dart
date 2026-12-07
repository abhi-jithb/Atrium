import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/spending_entries.dart';

part 'spending_entries_dao.g.dart';

@DriftAccessor(tables: [SpendingEntries])
class SpendingEntriesDao extends DatabaseAccessor<AppDatabase>
    with _$SpendingEntriesDaoMixin {
  SpendingEntriesDao(super.db);

  Future<int> addSpending({
    required int incomeId,
    required String description,
    required int amountPaise,
  }) {
    return into(spendingEntries).insert(
      SpendingEntriesCompanion.insert(
        incomeId: incomeId,
        description: description,
        amountPaise: amountPaise,
      ),
    );
  }

  Stream<List<SpendingEntry>> watchSpendingForIncome(int incomeId) {
    return (select(spendingEntries)
          ..where((table) => table.incomeId.equals(incomeId))
          ..orderBy([
            (table) =>
                OrderingTerm(expression: table.id, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  Future<List<SpendingEntry>> getSpendingForIncome(int incomeId) {
    return (select(
      spendingEntries,
    )..where((table) => table.incomeId.equals(incomeId))).get();
  }

  Future<bool> updateSpending(SpendingEntry entry) {
    return update(spendingEntries).replace(entry);
  }

  Future<int> deleteSpending(int id) {
    return (delete(
      spendingEntries,
    )..where((table) => table.id.equals(id))).go();
  }

  Future<int> getTotalSpent(int incomeId) async {
    final entries = await getSpendingForIncome(incomeId);

    return entries.fold<int>(0, (total, entry) => total + entry.amountPaise);
  }
}
