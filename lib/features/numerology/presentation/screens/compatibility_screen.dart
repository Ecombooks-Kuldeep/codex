import 'package:astro_numina/features/numerology/domain/numerology_engine.dart';
import 'package:flutter/material.dart';

class CompatibilityScreen extends StatelessWidget {
  const CompatibilityScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final score = NumerologyEngine.compatibilityScore(1, 3);
    return Scaffold(
      appBar: AppBar(title: const Text('Compatibility Match')),
      body: Center(child: Text('Sample compatibility: $score%', style: Theme.of(context).textTheme.headlineLarge)),
    );
  }
}
