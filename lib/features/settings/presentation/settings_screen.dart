import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: ListView(children: const [
          SwitchListTile(value: true, onChanged: null, title: Text('Daily prediction notifications')),
          ListTile(title: Text('Language'), subtitle: Text('English now; localization-ready architecture')),
          ListTile(title: Text('Subscription'), subtitle: Text('Freemium, coupons, referrals, ads, and premium reports ready')),
        ]),
      );
}
