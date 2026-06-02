import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';

import '../network/dio_client.dart';
import '../../features/auth/presentation/providers/session_manager.dart';

final sl = GetIt.instance;
Future<void> init() async {

  sl.registerLazySingleton<SessionManager>(
        () => SessionManager(),
  );

  sl.registerLazySingleton<Dio>(
        () => DioClient.create(
      sl<SessionManager>(),
    ),
  );
}