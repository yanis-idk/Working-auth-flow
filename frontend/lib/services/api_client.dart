import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final storage = FlutterSecureStorage();
final dio = Dio(BaseOptions(baseUrl: 'http://10.0.2.2:8081'));

void setupDio() {
  dio.interceptors.add(InterceptorsWrapper(
    onRequest: (options, handler) async {
      final token = await storage.read(key: 'auth_token');
      if (token != null) options.headers['Authorization'] = 'Bearer $token';
      return handler.next(options);
    },
  ));
}