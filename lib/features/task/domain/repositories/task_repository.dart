// import '../entities/auth_user.dart';
// import '../entities/user.dart';

import '../entities/task.dart';

abstract class TaskRepository {
  Future<Task> createTask(
      String title,
      bool isCompleted,
      );
  Future<Task> updateTask(
      int id,
      String title,
      bool isCompleted,
      );
  Future<List<Task>>getTasks();
  Future<void> deleteTask(
      int id,
      );
}