import 'package:dio/dio.dart';
import '../../../../core/error/api_error_handler.dart';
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
      throw handleDioError(e);
    }

  }

  Future<TaskModel> updateTask({
    required int id,
    required String title,
    required bool completed,
  }) async {
    try{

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
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
  Future<List<TaskModel>> getTasks() async {
    try{
      final response = await dio.get('/task');

      return (response.data['data'] as List)
          .map(
            (task) => TaskModel.fromJson(task),
      )
          .toList();
    } on DioException catch (e) {
      throw handleDioError(e);
    }

  }

  Future<void> deleteTask({
    required int id,
  }) async {
    try{
      await dio.delete(
        '/task/$id',
      );
    } on DioException catch (e) {
      throw handleDioError(e);
    }


  }

}