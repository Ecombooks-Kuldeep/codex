import 'package:flutter/material.dart';

class LoShuGridView extends StatelessWidget {
  const LoShuGridView({required this.counts, super.key});
  final Map<int, int> counts;
  static const order = [4, 9, 2, 3, 5, 7, 8, 1, 6];

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: GridView.count(
        crossAxisCount: 3,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          for (final number in order)
            Card(
              color: (counts[number] ?? 0) == 0 ? Theme.of(context).colorScheme.errorContainer : Theme.of(context).colorScheme.primaryContainer,
              child: Center(child: Text('$number\n${List.filled(counts[number] ?? 0, '•').join()}', textAlign: TextAlign.center, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
            ),
        ],
      ),
    );
  }
}
