import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/income_records.dart';

part 'income_records_dao.g.dart';

@DriftAccessor(tables: [IncomeRecords])
class IncomeRecordsDao extends DatabaseAccessor<AppDatabase>
    with _$IncomeRecordsDaoMixin {
  IncomeRecordsDao(super.db);

  Future<int> addIncome({
    required String type,
    required String title,
    required int amountPaise,
    required DateTime date,
  }) {
    return into(incomeRecords).insert(
      IncomeRecordsCompanion.insert(
        type: type,
        title: title,
        amountPaise: amountPaise,
        date: date,
      ),
    );
  }

  Stream<List<IncomeRecord>> watchIncomeRecords({
    String? type,
    int? year,
    int? month,
    bool descending = true,
  }) {
    final query = select(incomeRecords);

    if (type != null) {
      query.where((table) => table.type.equals(type));
    }

    if (year != null) {
      query.where((table) => table.date.year.equals(year));
    }

    if (month != null) {
      query.where((table) => table.date.month.equals(month));
    }

    query.orderBy([
      (table) => OrderingTerm(
        expression: table.date,
        mode: descending ? OrderingMode.desc : OrderingMode.asc,
      ),
    ]);

    return query.watch();
  }

  Future<IncomeRecord?> getIncomeById(int id) {
    return (select(
      incomeRecords,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
  }

  Future<bool> updateIncome(IncomeRecord record) {
    return update(incomeRecords).replace(record);
  }

  Future<int> deleteIncome(int id) {
    return (delete(incomeRecords)..where((table) => table.id.equals(id))).go();
  }
}
