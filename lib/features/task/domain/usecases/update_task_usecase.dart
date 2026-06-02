import '../entities/task.dart';
import '../repositories/task_repository.dart';

class UpdateTaskUseCase {
  final TaskRepository repository;

  UpdateTaskUseCase(this.repository);

  Future<Task> call(
      int   id,
      String title,
      bool isCompleted,
      ) {
    return repository.updateTask(
      id,
      title,
      isCompleted,
    );
  }
}