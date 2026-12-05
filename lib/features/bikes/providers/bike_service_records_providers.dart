import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../database/app_database.dart';
import '../../../database/database_provider.dart';

final bikeServiceRecordsStreamProvider =
    StreamProvider.family<List<BikeServiceRecord>, int>((ref, bikeId) {
      final repository = ref.watch(bikeServiceRecordsRepositoryProvider);

      return repository.watchForBike(bikeId);
    });

final bikeServiceRecordDetailProvider =
    FutureProvider.family<BikeServiceRecord?, int>((ref, recordId) {
      final repository = ref.watch(bikeServiceRecordsRepositoryProvider);

      return repository.getById(recordId);
    });
