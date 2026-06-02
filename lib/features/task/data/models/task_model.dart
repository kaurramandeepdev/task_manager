import 'package:task_manager/features/task/domain/entities/task.dart';

class TaskModel extends Task {
  TaskModel({
    required super.id,
    required super.title, required super.completed, required super.userId,
  });

  factory TaskModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return TaskModel(
      id: json['id'],
      title: json['title'],
      completed: json['completed'],
      userId: json['user_id'],
    );
  }
}