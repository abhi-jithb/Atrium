import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../database/app_database.dart';
import '../../../database/database_provider.dart';

final bikesStreamProvider = StreamProvider<List<Bike>>((ref) {
  final repository = ref.watch(bikesRepositoryProvider);
  return repository.watchAll();
});

final bikeDetailProvider = FutureProvider.family<Bike?, int>((ref, id) {
  final repository = ref.watch(bikesRepositoryProvider);
  return repository.getById(id);
});
