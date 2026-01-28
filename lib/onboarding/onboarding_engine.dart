import 'package:flutter/material.dart';
import 'controller/onboarding_controller.dart';
import 'overlay/onboarding_overlay.dart';

class OnboardingEngine {
  static void start(BuildContext context, OnboardingController controller) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => OnboardingOverlay(controller: controller),
    );
  }
}
