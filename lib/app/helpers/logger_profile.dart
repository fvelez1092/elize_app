// logger.dart
import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

class OnlyDebugFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) => kDebugMode; // solo en debug
}

final _basePrinter = PrettyPrinter(
  methodCount: 0,
  errorMethodCount: 4,
  lineLength: 90,
  noBoxingByDefault: true,
);

final logger = Logger(
  filter: OnlyDebugFilter(),
  printer: _basePrinter,
);

// Cache de loggers por tag
final _cache = <String, Logger>{};

Logger getLogger(String tag) => _cache.putIfAbsent(
  tag,
  () => Logger(
    filter: OnlyDebugFilter(),
    printer: PrefixPrinter(_basePrinter, trace: '[$tag]'),
  ),
);
