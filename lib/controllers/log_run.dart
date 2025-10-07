import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:runnerly_app/services/activity_service.dart';
import 'package:runnerly_app/services/storage_service.dart';

class LogRunController extends GetxController {
  final ActivityService _activityService = ActivityService();
  final StorageService _storageService = StorageService();

  final Rx<DateTime> selectedDate = DateTime.now().obs;
  final Rx<TimeOfDay> selectedDuration = const TimeOfDay(hour: 0, minute: 0).obs;
  final distanceController = TextEditingController();

  final RxBool isLoading = false.obs;

  @override
  void onClose() {
    distanceController.dispose();
    super.onClose();
  }

  Future<void> pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate.value,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != selectedDate.value) {
      selectedDate.value = picked;
    }
  }

  Future<void> pickDuration(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedDuration.value,
    );
    if (picked != null && picked != selectedDuration.value) {
      selectedDuration.value = picked;
    }
  }

  Future<void> saveRun() async {
    final distance = double.tryParse(distanceController.text);
    if (distance == null || distance <= 0) {
      Get.snackbar('Invalid Input', 'Please enter a valid distance.',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    final userId = await _storageService.getUserId();
    if (userId == null) {
      Get.snackbar('Error', 'User not found. Please log in again.',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }
    
    isLoading.value = true;
    try {
      final success = await _activityService.createActivity(
        userId: userId,
        date: selectedDate.value,
        distance: distance,
        duration: selectedDuration.value,
      );

      if (success) {
        Get.snackbar('Success', 'Run logged successfully!',
            backgroundColor: Colors.green, colorText: Colors.white);
        Get.back(result: true); 
      } else {
        Get.snackbar('Error', 'Failed to log run. Please try again.',
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } finally {
      isLoading.value = false;
    }
  }
}
