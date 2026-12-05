import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../database/app_database.dart';
import '../../../database/database_provider.dart';

final birthdaysStreamProvider =
    StreamProvider<List<Birthday>>((ref) {
  final repository = ref.watch(birthdaysRepositoryProvider);
  return repository.watchAll();
});

final birthdayDetailProvider =
    FutureProvider.family<Birthday?, int>((ref, id) {
  final repository = ref.watch(birthdaysRepositoryProvider);
  return repository.getById(id);
});