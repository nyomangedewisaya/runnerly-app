// lib/controllers/challenges_controller.dart
import 'package:get/get.dart';
import 'package:runnerly_app/models/challenge.dart';
import 'package:runnerly_app/services/challenge.dart';

class ChallengesController extends GetxController {
  final ChallengeService _challengeService = ChallengeService();

  final RxBool isLoading = true.obs;
  final RxList<Challenge> challenges = <Challenge>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchChallenges();
  }

  Future<void> fetchChallenges() async {
    try {
      isLoading.value = true;
      final result = await _challengeService.getActiveChallenges();
      challenges.assignAll(result);
    } finally {
      isLoading.value = false;
    }
  }

  void goToLeaderboard(int challengeId) {
    Get.toNamed('/leaderboard', arguments: challengeId);
  }
}
