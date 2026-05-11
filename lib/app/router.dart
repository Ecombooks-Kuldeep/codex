import 'package:astro_numina/features/auth/presentation/login_screen.dart';
import 'package:astro_numina/features/home/presentation/home_dashboard_screen.dart';
import 'package:astro_numina/features/numerology/presentation/screens/calculator_screen.dart';
import 'package:astro_numina/features/numerology/presentation/screens/chinese_grid_screen.dart';
import 'package:astro_numina/features/numerology/presentation/screens/compatibility_screen.dart';
import 'package:astro_numina/features/numerology/presentation/screens/daily_prediction_screen.dart';
import 'package:astro_numina/features/reports/presentation/report_detail_screen.dart';
import 'package:astro_numina/features/reports/presentation/saved_reports_screen.dart';
import 'package:astro_numina/features/settings/presentation/settings_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (_, __) => const LoginScreen()),
      GoRoute(path: '/home', builder: (_, __) => const HomeDashboardScreen()),
      GoRoute(path: '/calculator', builder: (_, __) => const CalculatorScreen()),
      GoRoute(path: '/grid', builder: (_, __) => const ChineseGridScreen()),
      GoRoute(path: '/daily', builder: (_, __) => const DailyPredictionScreen()),
      GoRoute(path: '/compatibility', builder: (_, __) => const CompatibilityScreen()),
      GoRoute(path: '/reports', builder: (_, __) => const SavedReportsScreen()),
      GoRoute(path: '/report/:id', builder: (_, state) => ReportDetailScreen(reportId: state.pathParameters['id']!)),
      GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
    ],
  );
});
