import 'dart:async';

import 'package:tusky/features/home/presentation/task_repository_provider.dart';
import 'package:tusky/features/home/presentation/view_models/task_detail_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final taskDetailViewModelProvider = AsyncNotifierProvider.autoDispose
    .family<TaskDetailViewModel, TaskDetailState, String>(
      TaskDetailViewModel.new,
    );

class TaskDetailViewModel extends AsyncNotifier<TaskDetailState> {
  final String taskID;
  TaskDetailViewModel(this.taskID);

  @override
  FutureOr<TaskDetailState> build() async {
    final repository = ref.watch(taskRepositoryProvider);
    final result = await repository.getTask(taskID);

    return result.fold<TaskDetailState>(
      TaskDetailError.new,
      (task) =>
          task == null ? const TaskDetailNotFound() : TaskDetailLoaded(task),
    );
  }
}
