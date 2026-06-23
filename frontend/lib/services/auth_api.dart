import 'api_client.dart';

class AuthApi {
  Future<void> register(String username, String password) {
    return dio.post('/register', data: {'username': username, 'password': password});
  }

  Future<String> login(String username, String password) async {
    final response = await dio.post('/login', data: {'username': username, 'password': password});
    return response.data['token'];
  }

  Future<String> fetchMe() async {
    final response = await dio.get('/me');
    return response.data['username'];
  }
}