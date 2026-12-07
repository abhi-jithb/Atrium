import '../../../database/app_database.dart';
import '../../../database/daos/income_records_dao.dart';
import '../../../database/daos/spending_entries_dao.dart';

class MoneyRepository {
  final IncomeRecordsDao incomeDao;
  final SpendingEntriesDao spendingDao;

  MoneyRepository({required this.incomeDao, required this.spendingDao});

  Future<int> addIncome({
    required String type,
    required String title,
    required int amountPaise,
    required DateTime date,
  }) {
    return incomeDao.addIncome(
      type: type,
      title: title,
      amountPaise: amountPaise,
      date: date,
    );
  }

  Stream<List<IncomeRecord>> watchIncomeRecords({
    String? type,
    int? year,
    int? month,
    bool descending = true,
  }) {
    return incomeDao.watchIncomeRecords(
      type: type,
      year: year,
      month: month,
      descending: descending,
    );
  }

  Future<IncomeRecord?> getIncomeById(int id) => incomeDao.getIncomeById(id);

  Future<bool> updateIncome(IncomeRecord record) =>
      incomeDao.updateIncome(record);

  Future<int> deleteIncome(int id) => incomeDao.deleteIncome(id);

  Future<int> addSpending({
    required int incomeId,
    required String description,
    required int amountPaise,
  }) {
    return spendingDao.addSpending(
      incomeId: incomeId,
      description: description,
      amountPaise: amountPaise,
    );
  }

  Stream<List<SpendingEntry>> watchSpending(int incomeId) =>
      spendingDao.watchSpendingForIncome(incomeId);

  Future<bool> updateSpending(SpendingEntry entry) =>
      spendingDao.updateSpending(entry);

  Future<int> deleteSpending(int id) => spendingDao.deleteSpending(id);

  Future<int> getTotalSpent(int incomeId) =>
      spendingDao.getTotalSpent(incomeId);
}
