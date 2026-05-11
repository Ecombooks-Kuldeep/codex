import 'package:astro_numina/features/numerology/domain/numerology_engine.dart';
import 'package:astro_numina/features/numerology/domain/numerology_profile.dart';
import 'package:astro_numina/features/numerology/presentation/widgets/lo_shu_grid_view.dart';
import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});
  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _name = TextEditingController(text: 'Aarav Sharma');
  final _mobile = TextEditingController(text: '9876543210');
  DateTime _dob = DateTime(1992, 7, 14);
  NumerologyProfile? _profile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Numerology Calculator')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(controller: _name, decoration: const InputDecoration(labelText: 'Full name')),
          TextField(controller: _mobile, decoration: const InputDecoration(labelText: 'Mobile number'), keyboardType: TextInputType.phone),
          ListTile(title: Text('DOB: ${_dob.toIso8601String().split('T').first}'), trailing: const Icon(Icons.calendar_month), onTap: () async {
            final picked = await showDatePicker(context: context, initialDate: _dob, firstDate: DateTime(1900), lastDate: DateTime.now());
            if (picked != null) setState(() => _dob = picked);
          }),
          FilledButton(onPressed: _calculate, child: const Text('Generate premium report')),
          if (_profile case final p?) ...[
            const SizedBox(height: 16),
            Text('Life Path ${p.lifePath} • Destiny ${p.destiny} • Driver ${p.driver} • Conductor ${p.conductor}', style: Theme.of(context).textTheme.titleLarge),
            Text('Soul Urge ${p.soulUrge}, Personality ${p.personality}, Kua ${p.kua}, Mobile ${p.mobileRoot}'),
            const SizedBox(height: 16),
            LoShuGridView(counts: p.loShuGrid),
            Text('Missing: ${p.missingNumbers.join(', ')}'),
            Text('Lucky colors: ${p.luckyColors.join(', ')}'),
          ],
        ],
      ),
    );
  }

  void _calculate() {
    setState(() {
      _profile = NumerologyEngine().calculate(NumerologyInput(fullName: _name.text, dateOfBirth: _dob, mobileNumber: _mobile.text));
    });
  }
}
