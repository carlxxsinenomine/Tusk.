import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tusky/features/home/domain/repositories/task_repository.dart';

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  throw StateError("Override taskRepositoryProvide in ProviderScope");
});
