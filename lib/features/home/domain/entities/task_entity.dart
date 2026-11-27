import 'package:equatable/equatable.dart';

class TaskEntity extends Equatable {
  final String taskID;
  final String title;
  final String description;
  final DateTime updatedAt;

  const TaskEntity({
    required this.taskID,
    required this.title,
    required this.description,
    required this.updatedAt,
  });

  TaskEntity copyWith({
    String? title,
    String? description,
    DateTime? updatedAt,
  }) => TaskEntity(
    taskID: taskID,
    title: title ?? this.title,
    description: description ?? this.description,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  @override
  // TODO: implement props
  List<Object?> get props => [taskID, title, description, updatedAt];
}
