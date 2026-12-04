import 'package:dartz/dartz.dart';
import 'package:tusky/core/error/failures.dart';
import 'package:tusky/features/home/domain/entities/task_entity.dart';

abstract class TaskRepository {
  Stream<Either<TaskFailure, List<TaskEntity>>> watchTasks();
  Future<Either<TaskFailure, TaskEntity?>> getTask(String taskID);
  Future<Either<TaskFailure, Unit>> saveTask(TaskEntity task);
  Future<Either<TaskFailure, bool>> deleteTask(String taskID);
}
