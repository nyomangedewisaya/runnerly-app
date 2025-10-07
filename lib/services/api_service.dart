import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:runnerly_app/constructor.dart';
import 'package:runnerly_app/services/storage_service.dart';

class ApiService {
  final StorageService _storageService = StorageService();

  // Helper headers with token
  Future<Map<String, String>> _getHeaders() async {
    final token = await _storageService.getToken();
    final headers = {
      'Content-Type': 'application/json; charset=UTF-8',
    };
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  // Post with token
  Future<http.Response> post(String endpoint, Map<String, dynamic> body) async {
    final url = Uri.parse('${Constructor.baseUrl}$endpoint');
    final headers = await _getHeaders();
    return await http.post(
      url,
      headers: headers,
      body: jsonEncode(body),
    );
  }

  // Get with token
  Future<http.Response> get(String endpoint) async {
    final url = Uri.parse('${Constructor.baseUrl}$endpoint');
    final headers = await _getHeaders();
    return await http.get(
      url,
      headers: headers,
    );
  }
}
