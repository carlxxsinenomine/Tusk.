import 'package:equatable/equatable.dart';
import 'package:tusky/core/error/failures.dart';
import 'package:tusky/features/home/domain/entities/task_entity.dart';

sealed class TaskState extends Equatable {
  const TaskState();
}

class TasksLoaded extends TaskState {
  final List<TaskEntity> tasks;

  TasksLoaded(List<TaskEntity> tasks) : tasks = List.unmodifiable(tasks);

  @override
  List<Object?> get props => [tasks];
}

class TasksError extends TaskState {
  final TaskFailure failure;
  const TasksError(this.failure);

  @override
  List<Object?> get props => [failure];
}
