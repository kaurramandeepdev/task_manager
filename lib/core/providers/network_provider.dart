import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/presentation/providers/session_manager.dart';
import '../network/dio_client.dart';

final sessionManagerProvider =
Provider<SessionManager>((ref) {
  return SessionManager();
});

final dioProvider = Provider<Dio>((ref) {
  return DioClient.create(
    ref.read(sessionManagerProvider),
  );
});