import 'package:get/get.dart';
import 'package:runnerly_app/models/leaderboard.dart';
import 'package:runnerly_app/services/challenge.dart';

class LeaderboardController extends GetxController {
  final ChallengeService _challengeService = ChallengeService();

  final RxBool isLoading = true.obs;
  final Rx<Leaderboard?> leaderboard = Rx<Leaderboard?>(null);
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    final challengeId = Get.arguments as int?;
    if (challengeId != null) {
      fetchLeaderboard(challengeId);
    } else {
      isLoading.value = false;
      errorMessage.value = 'Challenge ID not found. Please go back.';
    }
  }

  Future<void> fetchLeaderboard(int challengeId) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final result = await _challengeService.getLeaderboard(challengeId);
      if (result != null) {
        leaderboard.value = result;
      } else {
        errorMessage.value = 'Could not load leaderboard data.';
      }
    } finally {
      isLoading.value = false;
    }
  }
}
