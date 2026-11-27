import 'package:isar_community/isar.dart';
import 'package:tusky/features/home/domain/entities/task_entity.dart';

part 'task_collection.g.dart';

@collection
class TaskCollection {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true, type: IndexType.value)
  late String taskID;

  late String title;
  late String description;

  @Index()
  late DateTime updatedAt;

  TaskEntity toDomain() => TaskEntity(
    taskID: taskID,
    title: title,
    description: description,
    updatedAt: updatedAt.toUtc(),
  );

  static TaskCollection fromDomain(TaskEntity task) => TaskCollection()
    ..taskID = task.taskID
    ..title = task.title
    ..description = task.description
    ..updatedAt = task.updatedAt.toUtc();
}
