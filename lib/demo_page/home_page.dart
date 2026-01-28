import 'package:flutter/material.dart';
import '../onboarding/controller/onboarding_controller.dart';
import '../onboarding/model/onboarding_step_model.dart';
import '../onboarding/onboarding_engine.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final GlobalKey btnKey = GlobalKey();
  final GlobalKey cardKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final controller = OnboardingController([
      OnboardingStep(
        targetKey: btnKey,
        title: "This is Button",
        description: "Click here to perform action",
      ),
      OnboardingStep(
        targetKey: cardKey,
        title: "This is Card",
        description: "Important information shown here",
      ),
    ]);

    return Scaffold(
      appBar: AppBar(title: const Text("Onboarding Demo")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: ElevatedButton(
              key: btnKey,
              onPressed: () {},
              child: const Text("My Button"),
            ),
          ),
          const SizedBox(height: 40),
          Center(
            child: Card(
              key: cardKey,
              child: const Padding(
                padding: EdgeInsets.all(20),
                child: Text("My Important Card"),
              ),
            ),
          ),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: () {
              OnboardingEngine.start(context, controller);
            },
            child: const Text("Start Onboarding"),
          )
        ],
      ),
    );
  }
}
