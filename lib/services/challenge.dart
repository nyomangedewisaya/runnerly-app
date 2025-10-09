import 'dart:convert';
import 'package:get/get.dart';
import 'package:runnerly_app/models/challenge.dart';
import 'package:runnerly_app/models/leaderboard.dart';
import 'package:runnerly_app/services/api_service.dart';
import 'package:runnerly_app/services/auth_service.dart';

class ChallengeService {
  final ApiService _apiService = ApiService();
  final AuthService _authService = AuthService();

  Future<List<Challenge>> getActiveChallenges() async {
    try {
      final response = await _apiService.get('/challenges/active');

      if (response.statusCode == 200) {
        final List<dynamic> challengeList = jsonDecode(response.body);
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

  Future<Leaderboard?> getLeaderboard(int challengeId) async {
    try {
      final response = await _apiService.get('/challenges/$challengeId/leaderboard');

      if (response.statusCode == 200) {
        return Leaderboard.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 401) {
        await _authService.logout();
        Get.offAllNamed('/login');
        return null;
      } else {
        print('Failed to load leaderboard: ${response.body}');
        return null;
      }
    } catch (e) {
      print("Error fetching leaderboard: $e");
      return null;
    }
  }
}
