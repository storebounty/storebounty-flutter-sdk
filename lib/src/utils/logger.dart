class Logger {
  bool _debugMode = false;

  void setDebugMode(bool debug) {
    _debugMode = debug;
  }

  void info(String message) {
    if (_debugMode) print('[INFO] $message');
  }

  void success(String message) {
    if (_debugMode) print('[SUCCESS] $message');
  }

  void error(String message) {
    if (_debugMode) print('[ERROR] $message');
  }

  void warning(String message) {
    if (_debugMode) print('[WARNING] $message');
  }
}