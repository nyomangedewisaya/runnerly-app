import 'package:get/get.dart';
import 'package:runnerly_app/services/storage_service.dart';

class SplashController extends GetxController {
  final StorageService _storageService = StorageService();
  final RxBool isLogoVisible = false.obs;

  @override
  void onReady() {
    super.onReady();
    _startAnimationAndCheckAuth();
  }

  Future<void> _startAnimationAndCheckAuth() async {
    await Future.delayed(const Duration(milliseconds: 500));
    isLogoVisible.value = true;

    await Future.delayed(const Duration(seconds: 3));

    final userId = await _storageService.getUserId();
    final token = await _storageService.getToken();

    if (userId != null && token != null) {
      Get.offAllNamed('/home', arguments: userId);
    } else {
      Get.offAllNamed('/login');
    }
  }
}
