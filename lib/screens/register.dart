import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:runnerly_app/constructor.dart';
import 'package:runnerly_app/controllers/register.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final RegisterController controller = Get.put(RegisterController());

    return Scaffold(
      backgroundColor: Constructor.runnerDarkBlue,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 30),
              Image.asset(
                'assets/images/logo-name-horiz.jpeg',
              ),
              const SizedBox(height: 64),
              const Text(
                'Register',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Constructor.runnerWhite,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              _buildTextField(
                controller: controller.nameController,
                hintText: 'Name',
              ),
              const SizedBox(height: 16),
              _buildTextField(
                controller: controller.emailController,
                hintText: 'Email',
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                controller: controller.ageController,
                hintText: 'Age',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              Obx(() => _buildTextField(
                    controller: controller.passwordController,
                    hintText: 'Password',
                    obscureText: !controller.isPasswordVisible.value,
                     suffixIcon: IconButton(
                      icon: Icon(
                        controller.isPasswordVisible.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Constructor.runnerLightGray,
                      ),
                      onPressed: controller.togglePasswordVisibility,
                    ),
                  )),
              const SizedBox(height: 32),
              Obx(() => SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: controller.isLoading.value ? null : controller.registerUser,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Constructor.runnerOrange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: controller.isLoading.value
                          ? const CircularProgressIndicator(color: Constructor.runnerWhite)
                          : const Text(
                              'SIGN UP',
                              style: TextStyle(
                                color: Constructor.runnerWhite,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                    ),
                  )),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already have an account? ",
                    style: TextStyle(color: Constructor.runnerLightGray),
                  ),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Text(
                      'Log in',
                      style: TextStyle(
                        color: Constructor.runnerOrange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    bool obscureText = false,
    TextInputType? keyboardType,
    Widget? suffixIcon,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      style: const TextStyle(color: Constructor.runnerWhite),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Constructor.runnerLightGray),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Constructor.runnerOrange, width: 2),
        ),
      ),
    );
  }
}

