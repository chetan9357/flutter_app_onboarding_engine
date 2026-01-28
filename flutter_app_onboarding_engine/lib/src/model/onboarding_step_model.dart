import 'package:flutter/material.dart';

class OnboardingStep {
  final GlobalKey targetKey;
  final String title;
  final String description;

  OnboardingStep({
    required this.targetKey,
    required this.title,
    required this.description,
  });
}
