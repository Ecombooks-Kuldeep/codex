import 'package:astro_numina/core/widgets/premium_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <({String title, IconData icon, String route})>[
      (title: 'Calculator', icon: Icons.calculate, route: '/calculator'),
      (title: 'Chinese Grid', icon: Icons.grid_3x3, route: '/grid'),
      (title: 'Daily Prediction', icon: Icons.today, route: '/daily'),
      (title: 'Compatibility', icon: Icons.favorite, route: '/compatibility'),
      (title: 'Saved Reports', icon: Icons.picture_as_pdf, route: '/reports'),
      (title: 'Settings', icon: Icons.settings, route: '/settings'),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Your Cosmic Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const PremiumCard(child: Text('Today favors aligned action, thoughtful communication, and practical money choices.', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600))),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              for (final item in items)
                Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: () => context.go(item.route),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(item.icon, size: 36), const SizedBox(height: 12), Text(item.title)]),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
