import '../model/onboarding_step_model.dart';

class OnboardingController {
  final List<OnboardingStep> steps;
  int currentStep = 0;

  OnboardingController(this.steps);

  OnboardingStep get step => steps[currentStep];

  bool get isLast => currentStep == steps.length - 1;

  void next() {
    if (!isLast) currentStep++;
  }

  void reset() {
    currentStep = 0;
  }
}
