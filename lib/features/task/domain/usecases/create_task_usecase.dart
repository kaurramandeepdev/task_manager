import '../entities/task.dart';
import '../repositories/task_repository.dart';

class CreateTaskUseCase {
  final TaskRepository repository;

  CreateTaskUseCase(this.repository);

  Future<Task> call(
      String title,
      ) {
    return repository.createTask(
      title,
      false,
    );
  }
}