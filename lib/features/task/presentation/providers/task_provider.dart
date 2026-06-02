import 'package:task_manager/features/task/domain/usecases/delete_tasks_usecase.dart';
import 'package:task_manager/features/task/presentation/providers/task_dependencies.dart';
import 'package:task_manager/features/task/presentation/providers/task_state.dart';

import '../../domain/entities/task.dart';
import '../../domain/usecases/create_task_usecase.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../domain/usecases/get_tasks_usecase.dart';
import '../../domain/usecases/update_task_usecase.dart';


class TaskNotifier extends StateNotifier<TaskState> {
  final CreateTaskUseCase createTaskUseCase;
  final UpdateTaskUseCase updateTaskUseCase;
  final DeleteTaskUseCase deleteTaskUseCase;
  final GetTasksUseCase getTasksUseCase;


  TaskNotifier(this.createTaskUseCase,  this.updateTaskUseCase, this.getTasksUseCase, this.deleteTaskUseCase,)
      : super(const TaskState());


  Future<void> createTask(
      String title,
      ) async {
    try {
      state = state.copyWith(
        isLoading: true,
        isSuccess: false,
        error: null,
      );

      final task =
      await createTaskUseCase(title);

      state = state.copyWith(
        isLoading: false,
        isSuccess: true,
        tasks: [...state.tasks, task],
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isSuccess: false,
        error: e.toString(),
      );
    }
  }
  Future<void> updateTask(
      int id,
      String title,
      bool completed,
      ) async {
    try {
      final updatedTask =
      await updateTaskUseCase(
        id,
        title,
        completed,
      );

      state = state.copyWith(
        tasks: state.tasks.map((task) {
          if (task.id == id) {
            return updatedTask;
          }
          return task;
        }).toList(),
      );
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
      );
    }
  }

  Future<void> deleteTask(
      int id,
      ) async {
    try {
      state = state.copyWith(
        isLoading: true,
        isSuccess: false,
        error: null,
      );
      state = state.copyWith(
        isLoading: false,
        isSuccess: true,
        tasks: state.tasks
            .where((task) => task.id != id)
            .toList(),
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isSuccess: false,
        error: e.toString(),
      );
    }
  }

  Future<void> getTasks() async {
    try {
      state = state.copyWith(
        isLoading: true,
      );

      final tasks =
      await getTasksUseCase();

      state = state.copyWith(
        isLoading: false,
        tasks: tasks,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }


}

final taskProvider =
StateNotifierProvider<TaskNotifier, TaskState>(
      (ref) {
    return TaskNotifier(
      ref.read(createTaskUseCaseProvider),
      ref.read(updateTaskUseCaseProvider),
      ref.read(getTaskUseCaseProvider),
      ref.read(deleteTaskUseCaseProvider),
    );
  },
);