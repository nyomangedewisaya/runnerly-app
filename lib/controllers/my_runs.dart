import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:runnerly_app/models/activity.dart';
import 'package:runnerly_app/services/activity_service.dart';
import 'package:runnerly_app/services/storage_service.dart';

class MyRunsController extends GetxController {
  final ActivityService _activityService = ActivityService();
  final StorageService storageService = StorageService();

  final RxBool isLoading = true.obs;
  final RxList<Activity> _allActivities = <Activity>[].obs;
  final RxList<Activity> filteredActivities = <Activity>[].obs;

  final Rx<DateTime?> startDate = Rx<DateTime?>(null);
  final Rx<DateTime?> endDate = Rx<DateTime?>(null);

  @override
  void onInit() {
    super.onInit();
    _fetchInitialData();
  }

  Future<void> _fetchInitialData() async {
    final userId = await storageService.getUserId();
    if (userId != null) {
      await fetchActivities(userId);
    }
  }

  Future<void> fetchActivities(int userId) async {
    try {
      isLoading.value = true;
      final activities = await _activityService.getAllActivities(userId);
      _allActivities.assignAll(activities);
      _filterActivities();
    } finally {
      isLoading.value = false;
    }
  }

  void _filterActivities() {
    List<Activity> tempActivities = List.from(_allActivities);

    if (startDate.value != null) {
      tempActivities = tempActivities.where((activity) {
        final activityDate = DateTime(activity.createdAt.year, activity.createdAt.month, activity.createdAt.day);
        final filterDate = DateTime(startDate.value!.year, startDate.value!.month, startDate.value!.day);
        return activityDate.isAtSameMomentAs(filterDate) || activityDate.isAfter(filterDate);
      }).toList();
    }

    if (endDate.value != null) {
      tempActivities = tempActivities.where((activity) {
        final activityDate = DateTime(activity.createdAt.year, activity.createdAt.month, activity.createdAt.day);
        final filterDate = DateTime(endDate.value!.year, endDate.value!.month, endDate.value!.day);
        return activityDate.isAtSameMomentAs(filterDate) || activityDate.isBefore(filterDate);
      }).toList();
    }

    filteredActivities.assignAll(tempActivities);
  }

  Future<void> selectStartDate(BuildContext context) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: startDate.value ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: endDate.value ?? DateTime.now(),
    );
    if (pickedDate != null) {
      startDate.value = pickedDate;
      _filterActivities();
    }
  }

  Future<void> selectEndDate(BuildContext context) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: endDate.value ?? DateTime.now(),
      firstDate: startDate.value ?? DateTime(2020), 
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) {
      endDate.value = pickedDate;
      _filterActivities();
    }
  }
}

