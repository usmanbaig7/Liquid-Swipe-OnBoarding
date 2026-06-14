import 'package:flutter/material.dart';

class OnboardingIllustration extends StatelessWidget {
  final Color color;
  final String imageData;

  const OnboardingIllustration({
    super.key,
    required this.color,
    required this.imageData,
  });

  @override
  Widget build(BuildContext context) {
    final double diameter = MediaQuery.of(context).size.width * 0.90;

    return SizedBox(
      width: diameter,
      height: diameter,
      child: Image.asset(
        imageData,
        fit: BoxFit.contain,
      ),
    );
  }
}
