import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:runnerly_app/constructor.dart';
import 'package:runnerly_app/controllers/log_run.dart';

class LogRunScreen extends StatelessWidget {
  const LogRunScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LogRunController controller = Get.put(LogRunController());

    return Scaffold(
      backgroundColor: Constructor.runnerDarkBlue,
      appBar: AppBar(
        backgroundColor: Constructor.runnerDarkBlue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Constructor.runnerWhite),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Log Run',
          style: TextStyle(
              color: Constructor.runnerWhite, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildTappableField(
              label: 'Date',
              child: Obx(() => Text(
                    DateFormat('MMM d, yyyy').format(controller.selectedDate.value),
                    style: const TextStyle(color: Constructor.runnerWhite, fontSize: 18),
                  )),
              onTap: () => controller.pickDate(context),
            ),
            const SizedBox(height: 24),
            _buildInputField(
              label: 'Distance',
              controller: controller.distanceController,
              suffixText: 'km',
            ),
            const SizedBox(height: 24),
            _buildDurationInput(
              hourController: controller.hourController,
              minuteController: controller.minuteController,
              secondController: controller.secondController,
            ),
            const SizedBox(height: 48),
            Obx(() => SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value ? null : controller.saveRun,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Constructor.runnerOrange,
                      disabledBackgroundColor: Constructor.runnerOrange.withValues(alpha: 0.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: controller.isLoading.value
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              color: Constructor.runnerWhite,
                              strokeWidth: 3,
                            ),
                          )
                        : const Text(
                            'Save',
                            style: TextStyle(
                              color: Constructor.runnerWhite,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildTappableField({
    required String label,
    required Widget child,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Constructor.runnerWhite, fontSize: 16),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: Constructor.runnerDarkGray,
              borderRadius: BorderRadius.circular(12),
            ),
            child: child,
          ),
        ),
      ],
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required String suffixText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Constructor.runnerWhite, fontSize: 16),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: const TextStyle(
              color: Constructor.runnerWhite,
              fontSize: 36,
              fontWeight: FontWeight.bold),
          decoration: InputDecoration(
            filled: true,
            fillColor: Constructor.runnerDarkGray,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            suffixText: suffixText,
            suffixStyle: const TextStyle(
              color: Constructor.runnerLightGray,
              fontSize: 24,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDurationInput({
    required TextEditingController hourController,
    required TextEditingController minuteController,
    required TextEditingController secondController,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Duration',
          style: TextStyle(color: Constructor.runnerWhite, fontSize: 16),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Constructor.runnerDarkGray,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _DurationTextField(controller: hourController, hint: 'HH'),
              const _DurationSeparator(),
              _DurationTextField(controller: minuteController, hint: 'MM'),
              const _DurationSeparator(),
              _DurationTextField(controller: secondController, hint: 'SS'),
            ],
          ),
        ),
      ],
    );
  }
}

class _DurationTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  const _DurationTextField({required this.controller, required this.hint});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Constructor.runnerWhite,
          fontSize: 36,
          fontWeight: FontWeight.bold,
        ),
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(2),
        ],
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: TextStyle(
            color: Constructor.runnerLightGray.withValues(alpha: 0.3),
            fontSize: 36,
          ),
        ),
      ),
    );
  }
}

class _DurationSeparator extends StatelessWidget {
  const _DurationSeparator();
  @override
  Widget build(BuildContext context) {
    return const Text(
      ':',
      style: TextStyle(
        color: Constructor.runnerWhite,
        fontSize: 36,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

