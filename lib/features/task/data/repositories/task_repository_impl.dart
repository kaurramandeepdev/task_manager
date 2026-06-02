
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasource/task_remote_datasource.dart';

class TaskRepositoryImpl
    implements TaskRepository {
  final TaskRemoteDataSource datasource;

  TaskRepositoryImpl(this.datasource);

  @override
  Future<Task> createTask(
      String title,
      bool isCompleted
      ) {
    return datasource.createTask(
      title: title,
      isCompleted: isCompleted,
    );
  }

  @override
  Future<Task> updateTask(
      int id,
      String title,
      bool isCompleted
      ) {
    return datasource.updateTask(
      title: title,
      id: id, completed: isCompleted,
    );
  }
  @override
  Future<void> deleteTask(
      int id,
      ) {
    return datasource.deleteTask(
      id: id,
    );
  }
  @override
  Future<List<Task>> getTasks() {
    return datasource.getTasks();
  }

}