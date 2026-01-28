import 'package:flutter/material.dart';
import 'controller/onboarding_controller.dart';
import 'model/onboarding_step_model.dart';
import 'overlay/onboarding_overlay.dart';

class OnboardingEngine {
  static void start(
      BuildContext context, {
        required List<OnboardingStep> steps,
      }) {
    final controller = OnboardingController(steps);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => OnboardingOverlay(controller: controller),
    );
  }
}
