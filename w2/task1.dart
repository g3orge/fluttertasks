void main() {
  final Logger logger1 = Logger();
  final Logger logger2 = Logger();
  
  print('logger1 = logger2 ? ${identical(logger1, logger2)}');
  
  logger1.info('l1.info log');
  logger1.warning('l1.warn log');
  logger1.log('l1 log');

  logger2.info('l2.info log');
  logger2.warning('l2.warn log');
  logger2.log('l2 log');
}

class Logger {
  static Logger? _instance;
  final DateTime now = DateTime.now();
  
  Logger._internal();
  
  factory Logger() {
    _instance ??= Logger._internal();
    return _instance!;
  }
  
  void log(String message) {
    print('[LOG] ${now.toString().substring(0, 19)}: $message');
  }

  void warning(String message) {
    print('[WARNING] ${now.toString().substring(0, 19)}: $message');
  }
  
  void info(String message) {
    print('[INFO] ${now.toString().substring(0, 19)}: $message');
  }
}

