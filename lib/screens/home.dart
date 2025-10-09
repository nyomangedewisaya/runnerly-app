import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:runnerly_app/constructor.dart';
import 'package:runnerly_app/controllers/home.dart';
import 'package:runnerly_app/models/activity.dart';
import 'package:runnerly_app/models/stats.dart'; 
import 'package:intl/intl.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String _formatActivityDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    final checkDate = DateTime(date.year, date.month, date.day);

    if (checkDate == today) {
      return 'Today';
    } else if (checkDate == yesterday) {
      return 'Yesterday';
    } else {
      return DateFormat('d MMM yyyy').format(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());

    return Scaffold(
      backgroundColor: Constructor.runnerDarkBlue,
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
                child: CircularProgressIndicator(color: Constructor.runnerOrange));
          }
          if (controller.stats.value == null) {
            return Column(
              children: [
                _buildHeader(controller),
                Text('Could not load data.',
                    style: TextStyle(color: Constructor.runnerWhite)),
              ],
            );
          }

          final stats = controller.stats.value!;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(controller),
                  const SizedBox(height: 24),
                  const Text(
                    'Track your progress,\nachieve your goals.',
                    style: TextStyle(
                      color: Constructor.runnerWhite,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildThisWeekCard(stats),
                  const SizedBox(height: 24),
                  _buildActionCards(),
                  const SizedBox(height: 32),
                  const Text(
                    'RECENT RUNS',
                    style: TextStyle(
                      color: Constructor.runnerWhite,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildRecentRunsList(stats.recentActivities),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildHeader(HomeController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(
          'assets/images/logo-name-horiz.jpeg', 
          height: 35,
        ),
        IconButton(
          onPressed: controller.showLogoutConfirmation,
          icon: const Icon(Icons.logout, color: Constructor.runnerWhite),
        ),
      ],
    );
  }

  Widget _buildThisWeekCard(UserStats stats) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Constructor.runnerDarkGray,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'THIS WEEK',
            style: TextStyle(
              color: Constructor.runnerWhite,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${stats.totalDistance} km',
                style: const TextStyle(
                color: Constructor.runnerWhite,
                fontSize: 24,
                fontWeight: FontWeight.bold)),
              Text(
                stats.totalDuration,style: const TextStyle(
                color: Constructor.runnerWhite,
                fontSize: 24,
                fontWeight: FontWeight.bold)),
            ],
          ),
          Divider(color: Constructor.runnerLightGray,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "AVG. PACE",
                style: const TextStyle(
                color: Constructor.runnerWhite,
                fontSize: 22,
                fontWeight: FontWeight.w500)),
              Text(
                '${stats.averagePaceString}/ km',
                style: const TextStyle(
                color: Constructor.runnerWhite,
                fontSize: 22,
                fontWeight: FontWeight.w500)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionCards() {
    return Row(
      children: [
        Expanded(
          child: _ActionCard(
            icon: Icons.directions_run,
            label: 'My Runs',
            onTap: () => Get.toNamed('/my_runs'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _ActionCard(
            icon: Icons.emoji_events,
            label: 'Challenges',
            onTap: () => Get.toNamed('/challenges'),
          ),
        ),
      ],
    );
  }

  Widget _buildRecentRunsList(List<Activity> recentActivities) {
    if (recentActivities.isEmpty) {
      return const Center(
        child: Text(
          'No recent runs found.',
          style: TextStyle(color: Constructor.runnerLightGray),
        ),
      );
    }
    
    final limitedActivities = recentActivities.take(5).toList();

    return ListView.separated(
      itemCount: limitedActivities.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final activity = recentActivities[index];
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Constructor.runnerDarkGray,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    activity.title,
                    style: const TextStyle(
                      color: Constructor.runnerWhite,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    _formatActivityDate(activity.createdAt), 
                    style: const TextStyle(
                      color: Constructor.runnerLightGray,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const Divider(color: Constructor.runnerDarkGray, height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _StatItem(
                    value: '${activity.distance} km',
                    label: 'DISTANCE',
                  ),
                  _StatItem(
                    value: activity.duration,
                    label: 'TIME',
                  ),
                  _StatItem(
                    value: activity.averagePace.isNotEmpty
                        ? '${activity.averagePace} /km'
                        : '00:00 /km',
                    label: 'AVG. PACE',
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _ActionCard(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24),
        decoration: BoxDecoration(
          color: Constructor.runnerDarkGray,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Icon(icon, color: Constructor.runnerOrange, size: 36),
            const SizedBox(height: 12),
            Text(label,
                style: const TextStyle(
                    color: Constructor.runnerWhite, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Constructor.runnerWhite,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            color: Constructor.runnerLightGray,
            fontSize: 10,
            letterSpacing: 1.1,
          ),
        ),
      ],
    );
  }
}