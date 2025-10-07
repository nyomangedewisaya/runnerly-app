import 'package:flutter/material.dart';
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
          icon: const Icon(Icons.keyboard_arrow_left, color: Constructor.runnerWhite),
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
            _buildTappableField(
              label: 'Duration',
              child: Obx(() {
                final duration = controller.selectedDuration.value;
                final formatted =
                    '${duration.hour.toString().padLeft(2, '0')}:${duration.minute.toString().padLeft(2, '0')}:00';
                return Text(
                  formatted,
                  style: const TextStyle(color: Constructor.runnerWhite, fontSize: 18),
                );
              }),
              onTap: () => controller.pickDuration(context),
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
          style: const TextStyle(color: Constructor.runnerLightGray, fontSize: 16),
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
          style: const TextStyle(color: Constructor.runnerLightGray, fontSize: 16),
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
              color: Constructor.runnerWhite,
              fontSize: 24,
            ),
          ),
        ),
      ],
    );
  }
}
