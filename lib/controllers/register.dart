import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:runnerly_app/services/auth_service.dart';

class RegisterController extends GetxController {
  final AuthService _authService = AuthService();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final ageController = TextEditingController();
  final passwordController = TextEditingController();

  final RxBool isLoading = false.obs;
  final RxBool isPasswordVisible = false.obs;

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    ageController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> registerUser() async {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        ageController.text.isEmpty ||
        passwordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'All fields must be filled.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    final age = int.tryParse(ageController.text.trim());
    if (age == null) {
      Get.snackbar('Invalid Input', 'Please enter a valid age.',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    isLoading.value = true;
    try {
      bool success = await _authService.register(
        username: nameController.text.trim().replaceAll(' ', '_').toLowerCase(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        fullName: nameController.text.trim(),
        age: age, 
      );

      if (success) {
        Get.snackbar(
          'Success',
          'Registration successful! Please log in.',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );

        await Future.delayed(const Duration(seconds: 2));
        Get.offNamed('/login');
      } else {
        Get.snackbar(
          'Registration Failed',
          'An error occurred. The email may already be in use.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'An unexpected error occurred. Please try again later.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
