import '../../domain/entities/task.dart';

class TaskState {
  final bool isLoading;
  final String? error;
  final bool isSuccess;
  final List<Task> tasks;

  const TaskState({
    this.isLoading = false,
    this.error,
    this.isSuccess = false,
    this.tasks = const [],
  });

  TaskState copyWith({
    bool? isLoading,
    bool? isSuccess,
    String? error,
    List<Task>? tasks,
  }) {
    return TaskState(
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      error: error,
      tasks: tasks ?? this.tasks,
    );
  }
}