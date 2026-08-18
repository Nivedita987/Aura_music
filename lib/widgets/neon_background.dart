import 'package:flutter/material.dart';

class NeonBackground extends StatelessWidget {
  const NeonBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topLeft,
          radius: 1.5,
          colors: [
            Color(0xFF6C5CE7),
            Color(0xFF0B0B12),
            Color(0xFF000000),
          ],
        ),
      ),
    );
  }
}