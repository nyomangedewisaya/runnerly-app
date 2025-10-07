import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:runnerly_app/constructor.dart';
import 'package:runnerly_app/controllers/challenge.dart';
import 'package:runnerly_app/models/challenge.dart';

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ChallengesController controller = Get.put(ChallengesController());

    return Scaffold(
      backgroundColor: Constructor.runnerDarkBlue,
      appBar: AppBar(
        backgroundColor: Constructor.runnerDarkBlue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_left, color: Constructor.runnerWhite),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Challenges',
          style: TextStyle(
              color: Constructor.runnerWhite, fontWeight: FontWeight.bold),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
              child: CircularProgressIndicator(color: Constructor.runnerOrange));
        }
        if (controller.challenges.isEmpty) {
          return const Center(
            child: Text('No active challenges available right now.',
                style: TextStyle(color: Constructor.runnerLightGray)),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16.0),
          itemCount: controller.challenges.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final challenge = controller.challenges[index];
            return _ChallengeCard(challenge: challenge);
          },
        );
      }),
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  final Challenge challenge;
  const _ChallengeCard({required this.challenge});

  @override
  Widget build(BuildContext context) {
    final ChallengesController controller = Get.find();

    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Constructor.runnerDarkGray,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            challenge.title,
            style: const TextStyle(
              color: Constructor.runnerWhite,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            challenge.description ?? 'No description available.',
            style: const TextStyle(
              color: Constructor.runnerLightGray,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _InfoColumn(
                label: 'Target ${challenge.challengeType}',
                value: '${challenge.targetValue} ${challenge.unit}',
              ),
              _InfoColumn(
                label: 'Deadline',
                value: DateFormat('MMM d').format(challenge.endDate),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => controller.goToLeaderboard(challenge.id),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              side: const BorderSide(color: Constructor.runnerLightGray, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'LEADERBOARD',
              style: TextStyle(
                color: Constructor.runnerWhite,
                fontWeight: FontWeight.bold,
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _InfoColumn extends StatelessWidget {
  final String label;
  final String value;
  const _InfoColumn({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            color: Constructor.runnerLightGray,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Constructor.runnerWhite,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
