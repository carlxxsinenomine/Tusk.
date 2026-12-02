import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' show StreamNotifier;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tusky/core/error/failures.dart';
import 'package:tusky/features/home/domain/entities/task_entity.dart';
import 'package:tusky/features/home/domain/repositories/task_repository.dart';
import 'package:tusky/features/home/presentation/task_repository_provider.dart';
import 'package:tusky/features/home/presentation/view_models/task_state.dart';

class TaskViewModel extends StreamNotifier<TaskState> {
  bool _busy = false;

  @override
  Stream<TaskState> build() {
    return ref
        .watch(taskRepositoryProvider)
        .watchTasks()
        .map(
          (result) => result.fold<TaskState>(TasksError.new, TasksLoaded.new),
        );
  }

  Future<void> _run(
    Future<Either<TaskFailure, Unit>> Function(TaskRepository) action,
  ) async {
    if (_busy) return; // dont execute
    _busy = true; // if not then set it to true since we gonn execute this func

    try {
      final repository = ref.read(taskRepositoryProvider);
      final result = await action(repository);
      result.fold<void>((failure) {
        state = AsyncData(TasksError(failure));
      }, (_) {});
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    } finally {
      _busy = false; // since tapos na
    }
  }

  void refresh() => ref.invalidateSelf();
}
