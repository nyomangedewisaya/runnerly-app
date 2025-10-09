import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:runnerly_app/services/activity_service.dart';
import 'package:runnerly_app/services/storage_service.dart';

class LogRunController extends GetxController {
  final ActivityService _activityService = ActivityService();
  final StorageService _storageService = StorageService();
  final Rx<DateTime> selectedDate = DateTime.now().obs;
  final distanceController = TextEditingController();
  final hourController = TextEditingController(text: '00');
  final minuteController = TextEditingController(text: '00');
  final secondController = TextEditingController(text: '00');
  final RxBool isLoading = false.obs;

  @override
  void onClose() {
    distanceController.dispose();
    hourController.dispose();
    minuteController.dispose();
    secondController.dispose();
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

  Future<void> saveRun() async {
    final distance = double.tryParse(distanceController.text);
    if (distance == null || distance <= 0) {
      Get.snackbar('Invalid Input', 'Please enter a valid distance.',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    final hours = int.tryParse(hourController.text) ?? 0;
    final minutes = int.tryParse(minuteController.text) ?? 0;
    final seconds = int.tryParse(secondController.text) ?? 0;

    if (minutes > 59 || seconds > 59) {
      Get.snackbar('Invalid input', 'Minute and second can not other than 59.',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }
    
    if (hours == 0 && minutes == 0 && seconds == 0) {
      Get.snackbar('Invalid input', 'Duration must be filled.',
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
        hours: int.tryParse(hourController.text) ?? 0,
        minutes: int.tryParse(minuteController.text) ?? 0,
        seconds: int.tryParse(secondController.text) ?? 0,
      );

      if (success) {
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

