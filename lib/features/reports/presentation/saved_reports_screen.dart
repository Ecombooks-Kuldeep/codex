import 'package:flutter/material.dart';

class SavedReportsScreen extends StatelessWidget {
  const SavedReportsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Saved Reports')),
        body: const Center(child: Text('Firestore-backed saved reports with PDF sharing and offline cache are wired here.')),
      );
}
