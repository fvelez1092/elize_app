import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

/// Small persistent fallback for diagnostics when the server log endpoint fails.
class AppErrorLog {
  AppErrorLog._();

  static const _fileName = 'elize-diagnostics.jsonl';
  static const _maxBytes = 512 * 1024;
  static const _maxEntries = 300;

  static Future<File> _logFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/$_fileName');
  }

  static Future<String> record({
    required String process,
    required String action,
    required String error,
    String? stackTrace,
  }) async {
    final file = await _logFile();
    final entry = jsonEncode({
      'timestamp': DateTime.now().toUtc().toIso8601String(),
      'process': process,
      'action': action,
      'error': _redact(error),
      if (stackTrace != null) 'stackTrace': _redact(stackTrace),
    });

    await file.writeAsString('$entry\n', mode: FileMode.append, flush: true);
    if (await file.length() > _maxBytes) {
      final lines = await file.readAsLines();
      await file.writeAsString(
        '${lines.skip(lines.length > _maxEntries ? lines.length - _maxEntries : 0).join('\n')}\n',
        flush: true,
      );
    }

    debugPrint('[ELIZE_DIAGNOSTIC] $entry');
    debugPrint('[ELIZE_DIAGNOSTIC] saved at ${file.path}');
    return file.path;
  }

  static Future<String> readAll() async {
    final file = await _logFile();
    if (!await file.exists()) return '';
    return file.readAsString();
  }

  static String _redact(String value) => value
      .replaceAll(
        RegExp(
          r'(x-access-token|authorization|access_token|token|api_key)\s*[:=]\s*[^\s,;&]+',
          caseSensitive: false,
        ),
        r'$1=[REDACTED]',
      )
      .replaceAll(
        RegExp(r'(bearer\s+)[A-Za-z0-9._~+/=-]+', caseSensitive: false),
        r'$1[REDACTED]',
      );
}
