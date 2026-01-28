import 'package:flutter/material.dart';
import '../controller/onboarding_controller.dart';
import '../painter/hole_painter.dart';
import '../widgets/onboarding_tooltip.dart';

class OnboardingOverlay extends StatefulWidget {
  final OnboardingController controller;

  const OnboardingOverlay({super.key, required this.controller});

  @override
  State<OnboardingOverlay> createState() => _OnboardingOverlayState();
}

class _OnboardingOverlayState extends State<OnboardingOverlay> {
  Rect? targetRect;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _calculate());
  }

  void _calculate() {
    final key = widget.controller.step.targetKey;

    final context = key.currentContext;
    if (context == null) {
      debugPrint(
        "OnboardingEngine: Target widget not found for key: $key",
      );
      return;
    }

    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final offset = renderBox.localToGlobal(Offset.zero);

    setState(() {
      targetRect = offset & renderBox.size;
    });
  }


  void _next() {
    setState(() {
      widget.controller.next();
      if (widget.controller.isLast) {
        Navigator.of(context).pop();
      } else {
        _calculate();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (targetRect == null) return const SizedBox();

    return Stack(
      children: [
        CustomPaint(
          size: MediaQuery.of(context).size,
          painter: HolePainter(targetRect!),
        ),
        Positioned(
          top: targetRect!.bottom + 16,
          left: 24,
          right: 24,
          child: OnboardingTooltip(
            title: widget.controller.step.title,
            description: widget.controller.step.description,
            onNext: _next,
            isLast: widget.controller.isLast,
          ),
        ),
      ],
    );
  }
}
