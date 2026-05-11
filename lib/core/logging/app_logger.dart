import 'dart:developer' as developer;

class AppLogger {
  AppLogger._();
  static final AppLogger instance = AppLogger._();

  void info(String message, [Object? data]) => developer.log(message, name: 'AstroNumina', error: data);

  void error(String message, Object error, StackTrace? stackTrace) => developer.log(
        message,
        name: 'AstroNumina',
        error: error,
        stackTrace: stackTrace,
        level: 1000,
      );
}
