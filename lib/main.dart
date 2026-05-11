import 'package:astro_numina/app/astro_numina_app.dart';
import 'package:astro_numina/core/logging/app_logger.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FlutterError.onError = (details) {
    AppLogger.instance.error('Flutter error', details.exception, details.stack);
    FlutterError.presentError(details);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    AppLogger.instance.error('Uncaught platform error', error, stack);
    return true;
  };
  runApp(const ProviderScope(child: AstroNuminaApp()));
}
