import 'package:logger/logger.dart';

final logLevel = Level.debug;

final logger = Logger(
  level: logLevel,
  printer: PrettyPrinter(
      methodCount: 2, // number of method calls to be displayed
      errorMethodCount: 8, // number of method calls if stacktrace is provided
      lineLength: 120, // width of the output
      colors: true, // Colorful log messages
      printEmojis: true, // Print an emoji for each log message
      printTime: false // Should each log print contain a timestamp
      ), // Use the PrettyPrinter to format and print log
);

final loggerNoStack = Logger(
  level: logLevel,
  printer: PrettyPrinter(methodCount: 0),
);
