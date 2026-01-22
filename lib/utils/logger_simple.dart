import 'package:logger/logger.dart';

class AppLogger {
  static final _logger = Logger();

  static void log(String message, {Level level = Level.info}) {
    _logger.log(level, message);
  }
}
