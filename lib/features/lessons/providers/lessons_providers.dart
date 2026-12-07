import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../database/app_database.dart';
import '../../../database/database_provider.dart';

final lessonsStreamProvider = StreamProvider.family<List<Lesson>, bool>((
  ref,
  descending,
) {
  final repository = ref.watch(lessonsRepositoryProvider);
  return repository.watchAll(descending: descending);
});

final lessonDetailProvider = FutureProvider.family<Lesson?, int>((ref, id) {
  final repository = ref.watch(lessonsRepositoryProvider);
  return repository.getById(id);
});
