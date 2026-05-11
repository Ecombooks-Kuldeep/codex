import 'package:flutter/material.dart';

class ReportDetailScreen extends StatelessWidget {
  const ReportDetailScreen({required this.reportId, super.key});
  final String reportId;
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text('Report $reportId')), body: const Center(child: Text('Detailed report, charts, remedies, and share/download actions.')));
}
