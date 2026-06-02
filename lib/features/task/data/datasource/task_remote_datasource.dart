import 'package:dio/dio.dart';
import '../models/task_model.dart';


class TaskRemoteDataSource {
  final Dio dio;

  TaskRemoteDataSource(this.dio);

  Future<TaskModel> createTask({
    required String title,
    required bool isCompleted ,
  }) async {
    try{
      final response = await dio.post(
        '/task',
        data: {
          'title': title,
          'completed': isCompleted,
        },
      );
      final task = TaskModel.fromJson(
        response.data['data'],
      );

      return task;
      // return UserModel.fromJson(
      //   response.data,
      // );

    } on DioException catch (e) {
      final message =
          e.response?.data['message'] ??
              'Task creation failed';

      throw Exception(message);
    }

  }

  Future<TaskModel> updateTask({
    required int id,
    required String title,
    required bool completed,
  }) async {

    final response =
    await dio.put(
      '/task/$id',
      data: {
        'title': title,
        'completed': completed,
      },
    );

    return TaskModel.fromJson(
      response.data['data'],
    );
  }
  Future<List<TaskModel>> getTasks() async {
    final response = await dio.get('/task');

    return (response.data['data'] as List)
        .map(
          (task) => TaskModel.fromJson(task),
    )
        .toList();
  }

  Future<void> deleteTask({
    required int id,
  }) async {
    await dio.delete(
      '/task/$id',
    );

  }

}