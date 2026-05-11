import 'package:astro_numina/core/widgets/premium_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const PremiumCard(
                child: Column(
                  children: [
                    Icon(Icons.auto_awesome, size: 72),
                    SizedBox(height: 16),
                    Text('Astro Numina', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text('Premium numerology predictions for daily, career, relationship, money, and life trends.', textAlign: TextAlign.center),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(onPressed: () => context.go('/home'), icon: const Icon(Icons.login), label: const Text('Continue with Google')),
              TextButton(onPressed: () => context.go('/home'), child: const Text('Continue as guest')),
            ],
          ),
        ),
      ),
    );
  }
}
