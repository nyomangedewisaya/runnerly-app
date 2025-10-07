import 'dart:convert';
import 'package:get/get.dart';
import 'package:runnerly_app/models/challenge.dart';
import 'package:runnerly_app/services/api_service.dart';
import 'package:runnerly_app/services/auth_service.dart';

class ChallengeService {
  final ApiService _apiService = ApiService();
  final AuthService _authService = AuthService();

  Future<List<Challenge>> getActiveChallenges() async {
    try {
      final response = await _apiService.get('/challenges/active');

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final List<dynamic> challengeList = data['challenges'];
        return challengeList.map((json) => Challenge.fromJson(json)).toList();
      } else if (response.statusCode == 401) {
        await _authService.logout();
        Get.offAllNamed('/login');
        return [];
      } else {
        print('Failed to load challenges: ${response.body}');
        return [];
      }
    } catch (e) {
      print("Error fetching active challenges: $e");
      return [];
    }
  }
}
