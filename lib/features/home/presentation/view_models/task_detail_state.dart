import 'package:equatable/equatable.dart';
import 'package:tusky/core/error/failures.dart';
import 'package:tusky/features/home/domain/entities/task_entity.dart';

sealed class TaskDetailState extends Equatable {
  const TaskDetailState();
}

class TaskDetailLoaded extends TaskDetailState {
  final TaskEntity task;
  const TaskDetailLoaded(this.task);

  @override
  List<Object?> get props => [task];
}

class TaskDetailNotFound extends TaskDetailState {
  const TaskDetailNotFound();

  @override
  List<Object?> get props => [];
}

class TaskDetailError extends TaskDetailState {
  final TaskFailure failure;
  const TaskDetailError(this.failure);

  @override
  List<Object?> get props => [failure];
}
