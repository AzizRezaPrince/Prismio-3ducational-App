/// Custom logger stub for the application.
class AppLogger {
  static void verbose(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    print('[VERBOSE] $message');
  }

  static void debug(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    print('[DEBUG] $message');
  }

  static void info(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    print('[INFO] $message');
  }

  static void warning(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    print('[WARNING] $message');
  }

  static void error(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    print('[ERROR] $message');
  }

  static void fatal(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    print('[FATAL] $message');
  }

  static void log(dynamic message, {Level level = Level.debug, dynamic error, StackTrace? stackTrace}) {
    print('[LOG] $message');
  }

  static void setLogLevel(Level level) {}
}

class Level {
  static const Level verbose = Level._('VERBOSE');
  static const Level debug = Level._('DEBUG');
  static const Level info = Level._('INFO');
  static const Level warning = Level._('WARNING');
  static const Level error = Level._('ERROR');
  static const Level fatal = Level._('FATAL');
  static const Level nothing = Level._('NOTHING');
  
  final String _name;
  const Level._(this._name);
}
