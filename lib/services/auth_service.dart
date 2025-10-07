import 'dart:convert';
import 'package:runnerly_app/services/api_service.dart';
import 'package:runnerly_app/services/storage_service.dart';

class AuthService {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();

  // Login
  Future<bool> login(String email, String password) async {
    try {
      final response = await _apiService.post('/auth/login', {
        'email': email,
        'password': password,
      });

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final String token = data['token'];
        final int userId = data['user']['id'];

        await _storageService.saveToken(token);
        await _storageService.saveUserId(userId);

        print('Login berhasil! Token dan User ID disimpan.');
        return true;
      } else {
        print('Login gagal: ${response.body}');
        return false;
      }
    } catch (e) {
      print('Terjadi error saat login: $e');
      return false;
    }
  }

  // Register
  Future<bool> register({
    required String username,
    required String email,
    required String password,
    required String fullName,
    int? age,
  }) async {
    try {
      final response = await _apiService.post('/auth/register', {
        'username': username,
        'email': email,
        'password': password,
        'fullName': fullName,
        'age': age,
      });

      if (response.statusCode == 201) {
        print('Registrasi berhasil!');
        return true;
      } else {
        print('Registrasi gagal: ${response.body}');
        return false;
      }
    } catch (e) {
      print('Terjadi error saat registrasi: $e');
      return false;
    }
  }

  // Method for Logout
  Future<void> logout() async {
    await _storageService.clearSession();
    print('Sesi telah dihapus.');
    // Di sini Anda akan menavigasikan pengguna kembali ke halaman login.
  }
}
