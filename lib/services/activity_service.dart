import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:runnerly_app/models/activity.dart';
import 'package:runnerly_app/models/stats.dart';
import 'package:runnerly_app/services/api_service.dart';
import 'package:runnerly_app/services/auth_service.dart';

class ActivityService {
  final ApiService _apiService = ApiService();
  final AuthService _authService = AuthService();

  Future<UserStats?> getUserStats(int userId) async {
    try {
      final response = await _apiService.get('/activities/stats?userId=$userId');

      if (response.statusCode == 200) {
        return UserStats.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 401) {
        await _authService.logout();
        Get.offAllNamed('/login');
        return null;
      } else {
        return null;
      }
    } catch (e) {
      print("Error fetching activity stats: $e");
      return null;
    }
  }

  Future<List<Activity>> getAllActivities(int userId) async {
    try {
      final response = await _apiService.get('/activities?userId=$userId&pageSize=1000');

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) {
          try {
            return Activity.fromJson(json);
          } catch (e) {
            print("Error parsing single activity: $e");
            return null; 
          }
        }).whereType<Activity>().toList(); 
      } else if (response.statusCode == 401) {
        await _authService.logout();
        Get.offAllNamed('/login');
        return [];
      } else {
        return [];
      }
    } catch (e) {
      print("Error fetching all activities: $e");
      return [];
    }
  }

  Future<bool> createActivity({
    required int userId,
    required DateTime date,
    required double distance,
    required int hours,
    required int minutes,
    required int seconds,
  }) async {
    try {
      final String formattedDate = DateFormat('yyyy-MM-dd').format(date);
      final String formattedDuration =
          '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

      final body = {
        'userId': userId,
        'date': formattedDate,
        'distance': distance,
        'duration': {'time': formattedDuration},
      };

      final response = await _apiService.post('/activities', body);

      if (response.statusCode == 201) { 
        return true;
      } else {
        print('Failed to create activity: ${response.body}');
        return false;
      }
    } catch (e) {
      print("Error creating activity: $e");
      return false;
    }
  }
}
