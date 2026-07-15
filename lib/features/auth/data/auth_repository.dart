import '../../../core/api/api_client.dart';
import '../../../core/constants/app_constants.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthRepository {
  final ApiClient _apiClient;
  final FlutterSecureStorage _storage;

  AuthRepository(this._apiClient) : _storage = const FlutterSecureStorage();

  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await _apiClient.post(
      '/auth/login',
      data: {'email': email, 'password': password},
    );

    final data = response.data;
    await _storage.write(
      key: AppConstants.accessTokenKey,
      value: data['accessToken'],
    );
    await _storage.write(
      key: AppConstants.userRoleKey,
      value: data['user']['role'],
    );
    await _storage.write(
      key: AppConstants.userIdKey,
      value: data['user']['id'],
    );
    await _storage.write(
      key: AppConstants.userNameKey,
      value: data['user']['name'],
    );

    return data;
  }

  Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
    String role,
  ) async {
    final response = await _apiClient.post(
      '/auth/register',
      data: {'name': name, 'email': email, 'password': password, 'role': role},
    );

    final data = response.data;
    await _storage.write(
      key: AppConstants.accessTokenKey,
      value: data['accessToken'],
    );
    await _storage.write(
      key: AppConstants.userRoleKey,
      value: data['user']['role'],
    );
    await _storage.write(
      key: AppConstants.userIdKey,
      value: data['user']['id'],
    );
    await _storage.write(
      key: AppConstants.userNameKey,
      value: data['user']['name'],
    );

    return data;
  }

  Future<void> logout() async {
    await _apiClient.post('/auth/logout');
    await _storage.deleteAll();
  }

  Future<String?> getRole() => _storage.read(key: AppConstants.userRoleKey);
  Future<String?> getToken() => _storage.read(key: AppConstants.accessTokenKey);
  Future<String?> getUserName() => _storage.read(key: AppConstants.userNameKey);
}
