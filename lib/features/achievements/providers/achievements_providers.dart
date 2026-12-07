import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../database/app_database.dart';
import '../../../database/database_provider.dart';

final achievementsStreamProvider =
    StreamProvider.family<List<Achievement>, bool>((ref, descending) {
      final repository = ref.watch(achievementsRepositoryProvider);

      return repository.watchAll(descending: descending);
    });

final achievementDetailProvider = FutureProvider.family<Achievement?, int>((
  ref,
  id,
) {
  final repository = ref.watch(achievementsRepositoryProvider);

  return repository.getById(id);
});
