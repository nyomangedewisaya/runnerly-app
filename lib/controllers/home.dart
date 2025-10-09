import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:runnerly_app/models/stats.dart';
import 'package:runnerly_app/services/activity_service.dart';
import 'package:runnerly_app/services/auth_service.dart';
import 'package:runnerly_app/services/storage_service.dart';

import '../constructor.dart';

class HomeController extends GetxController {
  final ActivityService _activityService = ActivityService();
  final AuthService _authService = AuthService();
  final StorageService _storageService = StorageService();

  final RxBool isLoading = true.obs;
  final Rx<UserStats?> stats = Rx<UserStats?>(null);

  @override
  void onInit() {
    super.onInit();
    _initializeUserSession();
  }
  
  Future<void> _initializeUserSession() async {
    final userId = await _storageService.getUserId();
    
    if (userId != null) {
      fetchHomeData(userId);
    } else {
      logout();
    }
  }

  Future<void> fetchHomeData(int userId) async {
    try {
      isLoading.value = true;
      stats.value = await _activityService.getUserStats(userId);
    } catch(e) {
      print("Error in fetchHomeData: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void showLogoutConfirmation() {
    Get.dialog(
      AlertDialog(
        backgroundColor: Constructor.runnerDarkGray,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text(
          'Logout',
          style: TextStyle(color: Constructor.runnerWhite, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'Are you sure you want to logout?',
          style: TextStyle(color: Constructor.runnerLightGray),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(), 
            child: const Text(
              'Cancel',
              style: TextStyle(color: Constructor.runnerLightGray),
            ),
          ),
          TextButton(
            onPressed: () {
              logout(); 
            },
            child: const Text(
              'Logout',
              style: TextStyle(color: Constructor.runnerOrange, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> logout() async {
    await _authService.logout();
    Get.offAllNamed('/login');
  }
}

