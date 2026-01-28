import 'package:flutter/material.dart';

class OnboardingTooltip extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onNext;
  final bool isLast;

  const OnboardingTooltip({
    super.key,
    required this.title,
    required this.description,
    required this.onNext,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(description),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: onNext,
              child: Text(isLast ? "Finish" : "Next"),
            ),
          ],
        ),
      ),
    );
  }
}
