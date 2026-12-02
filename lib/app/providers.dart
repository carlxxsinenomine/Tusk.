import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tusky/core/storage/isar_provider.dart';
import 'package:tusky/features/home/data/repositories/task_repository_impl.dart';
import 'package:tusky/features/home/data/sources/local_data_source.dart';

final appTaskRepositoryProvider = Provider((ref) {
  return TaskRepositoryImpl(
    LocalDataSource(ref.watch(isarProvider)),
    report: ((error, stackTrace) {}),
  );
});
