import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../database/database_provider.dart';
import '../data/bike_expenses_repository.dart';

final bikeExpensesRepositoryProvider = Provider<BikeExpensesRepository>((ref) {
  final database = ref.watch(databaseProvider);
  return BikeExpensesRepository(database.bikeExpensesDao);
});

final bikeExpensesStreamProvider = StreamProvider.family((ref, int bikeId) {
  return ref.watch(bikeExpensesRepositoryProvider).watchForBike(bikeId);
});

final bikeExpenseTotalProvider = FutureProvider.family<double, int>((
  ref,
  bikeId,
) {
  return ref.watch(bikeExpensesRepositoryProvider).getTotal(bikeId);
});
