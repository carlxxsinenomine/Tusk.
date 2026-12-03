import 'package:dartz/dartz.dart';
import 'package:isar_community/isar.dart';
import 'package:tusky/core/error/failures.dart';
import 'package:tusky/features/home/data/models/task_collection.dart';
import 'package:tusky/features/home/data/sources/local_data_source.dart';
import 'package:tusky/features/home/domain/entities/task_entity.dart';
import 'package:tusky/features/home/domain/repositories/task_repository.dart';

typedef StorageErrorReporter =
    void Function(Object error, StackTrace stackTrace);

class TaskRepositoryImpl implements TaskRepository {
  final LocalDataSource _local;
  final StorageErrorReporter _report;

  TaskRepositoryImpl(this._local, {required this._report});

  static const _failure = LocalStorageFailure("Local storage is unavailble.");
  @override
  Future<Either<TaskFailure, bool>> deleteTask(String taskID) async {
    try {
      return Right(await _local.deleteByTaskID(taskID));
    } on IsarError catch (error, stackTrace) {
      _report(error, stackTrace);
      return const Left(_failure);
    }
  }

  @override
  Future<Either<TaskFailure, TaskEntity?>> getTask(String taskID) async {
    try {
      final taskEntityItem = await _local.getByTaskID(taskID);
      return Right(taskEntityItem!.toDomain());
    } on IsarError catch (error, stackTrace) {
      _report(error, stackTrace);
      return const Left(_failure);
    }
  }

  @override
  Future<Either<TaskFailure, Unit>> saveTask(TaskEntity task) async {
    try {
      await _local.put(TaskCollection.fromDomain(task));
      return Right(unit);
    } on IsarError catch (error, stackTrace) {
      _report(error, stackTrace);
      return const Left(_failure);
    }
  }

  @override
  Stream<Either<TaskFailure, List<TaskEntity>>> watchTasks() async* {
    try {
      // So await for is exclusive only for Stream type

      await for (final collections in _local.watchAll()) {
        yield Right(
          // List.unmodifiable() creates a read-only list that throws an error if any code tries to add, remove, or change its elements.
          //Simply calling .map() by itself will not execute your code—you must consume the result using .toList() (or another method that reads the items) to make it run.
          List<TaskEntity>.unmodifiable(collections.map((r) => r.toDomain())),
        );
      }
    } on IsarError catch (error, stackTrace) {
      _report(error, stackTrace);
      yield const Left(_failure);
    }
  }
}
