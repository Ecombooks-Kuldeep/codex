import 'package:astro_numina/features/numerology/domain/numerology_engine.dart';
import 'package:astro_numina/features/numerology/domain/numerology_profile.dart';
import 'package:astro_numina/features/numerology/presentation/widgets/lo_shu_grid_view.dart';
import 'package:flutter/material.dart';

class ChineseGridScreen extends StatelessWidget {
  const ChineseGridScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final profile = NumerologyEngine().calculate(NumerologyInput(fullName: 'Guest User', dateOfBirth: DateTime(1992, 7, 14), mobileNumber: '9876543210'));
    return Scaffold(
      appBar: AppBar(title: const Text('Lo Shu / Chinese Grid')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        LoShuGridView(counts: profile.loShuGrid),
        const SizedBox(height: 12),
        Text('The Lo Shu grid is displayed in the traditional 4-9-2 / 3-5-7 / 8-1-6 arrangement. Empty cells mark missing-number lessons; repeated dots show intensified traits.'),
      ]),
    );
  }
}
