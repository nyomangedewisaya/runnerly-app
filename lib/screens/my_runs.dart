import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:runnerly_app/constructor.dart';
import 'package:runnerly_app/controllers/home.dart';
import 'package:runnerly_app/controllers/my_runs.dart';

class MyRunsScreen extends StatelessWidget {
  const MyRunsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final MyRunsController controller = Get.put(MyRunsController());

    Future<void> handleBackNavigation() async {
      if (Get.isRegistered<HomeController>()) {
        final homeController = Get.find<HomeController>();
        final userId = await controller.storageService.getUserId();
        if (userId != null) {
          await homeController.fetchHomeData(userId);
        }
      }
      await Future.delayed(Duration.zero);
      Get.back();
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        if (didPop) return;
        handleBackNavigation(); 
      },
      child: Scaffold(
        backgroundColor: Constructor.runnerDarkBlue,
        appBar: AppBar(
          backgroundColor: Constructor.runnerDarkBlue,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.keyboard_arrow_left, color: Constructor.runnerWhite),
            onPressed: handleBackNavigation,
          ),
          title: const Text(
            'My Runs',
            style: TextStyle(
                color: Constructor.runnerWhite, fontWeight: FontWeight.bold),
          ),
        ),
        floatingActionButton: FloatingActionButton(
            onPressed: () async {
              final result = await Get.toNamed('/log_run');
              
              if (result == true) {
                Get.snackbar(
                  'Success', 
                  'New run has been added successfully!',
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                  snackPosition: SnackPosition.TOP,
                );
    
                final userId = await controller.storageService.getUserId();
                if (userId != null) {
                  controller.fetchActivities(userId);
                }
              }
            },
            backgroundColor: Constructor.runnerOrange,
            child: const Icon(Icons.add, color: Constructor.runnerWhite),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              _buildDateFilter(context, controller),
              const SizedBox(height: 24),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(
                        child: CircularProgressIndicator(
                            color: Constructor.runnerOrange));
                  }
                  if (controller.filteredActivities.isEmpty) {
                    return const Center(
                      child: Text('No runs found for the selected dates.',
                          style: TextStyle(color: Constructor.runnerWhite)),
                    );
                  }
                  return ListView.separated(
                    itemCount: controller.filteredActivities.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final activity = controller.filteredActivities[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 24),
                        decoration: BoxDecoration(
                          color: Constructor.runnerDarkGray,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              DateFormat('MMM d, yyyy').format(activity.createdAt),
                              style: const TextStyle(
                                color: Constructor.runnerWhite,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              '${activity.distance} km',
                              style: const TextStyle(
                                color: Constructor.runnerWhite,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDateFilter(BuildContext context, MyRunsController controller) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Start Date',
                  style: TextStyle(color: Constructor.runnerWhite)),
              const SizedBox(height: 4),
              Obx(() => _DateFilterChip(
                    date: controller.startDate.value,
                    onTap: () => controller.selectStartDate(context),
                  )),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Text('-', style: TextStyle(color: Constructor.runnerWhite)),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('End Date',
                  style: TextStyle(color: Constructor.runnerWhite)),
              const SizedBox(height: 4),
              Obx(() => _DateFilterChip(
                    date: controller.endDate.value,
                    onTap: () => controller.selectEndDate(context),
                  )),
            ],
          ),
        ),
      ],
    );
  }
}

class _DateFilterChip extends StatelessWidget {
  final DateTime? date;
  final VoidCallback onTap;

  const _DateFilterChip({this.date, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Constructor.runnerWhite,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              date != null
                  ? DateFormat('dd-MM-yyyy').format(date!)
                  : 'Select Date',
              style: const TextStyle(color: Constructor.runnerDarkGray, fontSize: 16),
            ),
            const Icon(Icons.calendar_today,
                color: Constructor.runnerDarkGray, size: 16),
          ],
        ),
      ),
    );
  }
}

