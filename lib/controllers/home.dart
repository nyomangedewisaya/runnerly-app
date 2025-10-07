import 'package:get/get.dart';
import 'package:runnerly_app/models/stats.dart';
import 'package:runnerly_app/services/activity_service.dart';
import 'package:runnerly_app/services/auth_service.dart';

class HomeController extends GetxController {
  final ActivityService _activityService = ActivityService();
  final AuthService _authService = AuthService();

  final RxBool isLoading = true.obs;
  final Rx<UserStats?> stats = Rx<UserStats?>(null);

  @override
  void onInit() {
    super.onInit();
    final userId = Get.arguments as int?;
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
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    Get.offAllNamed('/login');
  }
}

