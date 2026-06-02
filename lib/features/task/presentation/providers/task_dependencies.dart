import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task_manager/features/task/domain/usecases/delete_tasks_usecase.dart';
import 'package:task_manager/features/task/domain/usecases/get_tasks_usecase.dart';
import 'package:task_manager/features/task/domain/usecases/update_task_usecase.dart';

import '../../../../core/providers/network_provider.dart';
import '../../data/datasource/task_remote_datasource.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../../domain/usecases/create_task_usecase.dart';

final taskRemoteDatasourceProvider =
Provider<TaskRemoteDataSource>((ref) {
  return TaskRemoteDataSource(
    ref.read(dioProvider),
  );
});

final taskRepositoryProvider =
Provider<TaskRepositoryImpl>((ref) {
  return TaskRepositoryImpl(
    ref.read(taskRemoteDatasourceProvider),
  );
});

final createTaskUseCaseProvider =
Provider<CreateTaskUseCase>((ref) {
  return CreateTaskUseCase(
    ref.read(taskRepositoryProvider),
  );
});

final updateTaskUseCaseProvider =
Provider<UpdateTaskUseCase>((ref) {
  return UpdateTaskUseCase(
    ref.read(taskRepositoryProvider),
  );
});

final getTaskUseCaseProvider =
Provider<GetTasksUseCase>((ref) {
  return GetTasksUseCase(
    ref.read(taskRepositoryProvider),
  );
});

final deleteTaskUseCaseProvider =
Provider<DeleteTaskUseCase>((ref) {
  return DeleteTaskUseCase(
    ref.read(taskRepositoryProvider),
  );
});