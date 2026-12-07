import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../database/app_database.dart';
import '../../../database/database_provider.dart';
import '../data/money_repository.dart';

final moneyRepositoryProvider = Provider<MoneyRepository>((ref) {
  return MoneyRepository(
    incomeDao: ref.watch(incomeRecordsDaoProvider),
    spendingDao: ref.watch(spendingEntriesDaoProvider),
  );
});

final incomeRecordsProvider =
    StreamProvider.family<List<IncomeRecord>, IncomeFilter>((ref, filter) {
      final repository = ref.watch(moneyRepositoryProvider);

      return repository.watchIncomeRecords(
        type: filter.type,
        year: filter.year,
        month: filter.month,
        descending: filter.descending,
      );
    });

final incomeDetailProvider = FutureProvider.family<IncomeRecord?, int>((
  ref,
  id,
) {
  return ref.watch(moneyRepositoryProvider).getIncomeById(id);
});

final spendingEntriesProvider = StreamProvider.family<List<SpendingEntry>, int>(
  (ref, incomeId) {
    return ref.watch(moneyRepositoryProvider).watchSpending(incomeId);
  },
);

final totalSpentProvider = FutureProvider.family<int, int>((ref, incomeId) {
  return ref.watch(moneyRepositoryProvider).getTotalSpent(incomeId);
});

class IncomeFilter {
  final String? type;
  final int? year;
  final int? month;
  final bool descending;

  const IncomeFilter({
    this.type,
    this.year,
    this.month,
    this.descending = true,
  });

  @override
  bool operator ==(Object other) {
    return other is IncomeFilter &&
        other.type == type &&
        other.year == year &&
        other.month == month &&
        other.descending == descending;
  }

  @override
  int get hashCode => Object.hash(type, year, month, descending);
}
