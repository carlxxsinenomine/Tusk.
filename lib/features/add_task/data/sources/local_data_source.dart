import 'package:isar_community/isar.dart';
import 'package:tusky/features/add_task/data/models/task_collection.dart';

class LocalDataSource {
  final Isar _isar;

  LocalDataSource(this._isar);

  Stream<List<TaskCollection>> watchAll() => _isar.taskCollections
      .where(sort: Sort.desc)
      .anyUpdatedAt()
      .watch(fireImmediately: true);

  Future<TaskCollection?> getByTaskID(String taskID) =>
      _isar.taskCollections.getByTaskID(taskID);

  Future<void> put(TaskCollection collection) async {
    await _isar.writeTxn(() async {
      await _isar.taskCollections.putByTaskID(collection);
    });
  }

  Future<bool> deleteByTaskID(String taskID) =>
      _isar.writeTxn(() => _isar.taskCollections.deleteByTaskID(taskID));
}
