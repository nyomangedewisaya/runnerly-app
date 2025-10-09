import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:runnerly_app/constructor.dart';
import 'package:runnerly_app/controllers/leaderboard.dart';
import 'package:runnerly_app/models/leaderboard.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LeaderboardController controller = Get.put(LeaderboardController());

    return Scaffold(
      backgroundColor: Constructor.runnerWhite, 
      appBar: AppBar(
        backgroundColor: Constructor.runnerDarkBlue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_left, color: Constructor.runnerWhite),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Leaderboard',
          style: TextStyle(
              color: Constructor.runnerWhite, fontWeight: FontWeight.bold),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
              child: CircularProgressIndicator(color: Constructor.runnerOrange));
        }
        if (controller.errorMessage.isNotEmpty) {
          return Center(
            child: Text(
              controller.errorMessage.value,
              style: const TextStyle(color: Constructor.runnerDarkBlue),
            ),
          );
        }
        if (controller.leaderboard.value == null) {
          return const Center(
            child: Text(
              'No data available.',
              style: TextStyle(color: Constructor.runnerDarkBlue),
            ),
          );
        }

        final leaderboard = controller.leaderboard.value!;
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          itemCount: leaderboard.participants.length,
          separatorBuilder: (_, __) => const Divider(
            height: 1,
            thickness: 1,
            color: Color(0xFFEEEEEE),
            indent: 16,
            endIndent: 16,
          ),
          itemBuilder: (context, index) {
            final participant = leaderboard.participants[index];
            return _ParticipantTile(
              participant: participant,
              rank: index + 1,
              targetValue: leaderboard.targetValue ?? 1.0,
            );
          },
        );
      }),
    );
  }
}

class _ParticipantTile extends StatelessWidget {
  final Participant participant;
  final int rank;
  final num targetValue; 

  const _ParticipantTile({
    required this.participant,
    required this.rank,
    required this.targetValue, 
  });

  @override
  Widget build(BuildContext context) {
    final double progressPercentage = (targetValue > 0) ? (participant.progress / targetValue) : 0.0;
    final int roundedPercentage = (progressPercentage * 100).round();
    final bool isCompleted = roundedPercentage >= 100;
    final double progressBarValue = progressPercentage.clamp(0.0, 1.0);
    final String percentageText = '${roundedPercentage.clamp(0, 100)}%';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Row(
        children: [
          Text(
            rank.toString(),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Constructor.runnerDarkBlue,
            ),
          ),
          const SizedBox(width: 24),
          CircleAvatar(
            radius: 24,
            backgroundColor: Constructor.runnerLightGray.withValues(alpha: 0.4),
            backgroundImage: AssetImage(participant.profilePictureUrl ?? "assets/images/profile-icon.png")
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      participant.username,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Constructor.runnerDarkBlue,
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (isCompleted)
                      const Icon(Icons.emoji_events,
                          color: Colors.orangeAccent, size: 20),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progressBarValue, 
                    minHeight: 10,
                    backgroundColor: Constructor.runnerLightGray.withValues(alpha: 0.3),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                        Constructor.runnerDarkBlue),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Text(
            percentageText, 
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Constructor.runnerDarkBlue,
            ),
          ),
        ],
      ),
    );
  }
}