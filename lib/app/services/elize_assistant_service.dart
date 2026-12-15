import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:elize/app/helpers/app_error_log.dart';
import 'package:flutter/foundation.dart' show debugPrint, kDebugMode;
import 'package:get/get.dart';

class ElizeAssistantReply {
  const ElizeAssistantReply({required this.text, this.missing = const []});

  final String text;
  final List<String> missing;
}

class ElizeAssistantException implements Exception {
  const ElizeAssistantException(this.message);

  final String message;

  @override
  String toString() => message;
}

class ElizeAssistantService extends GetConnect {
  static const String assistantBaseUrl =
      'https://g4jpp54b-3000.brs.devtunnels.ms';
  static const String _chatPath = '/api/chat';

  @override
  void onInit() {
    httpClient.timeout = const Duration(seconds: 30);
    super.onInit();
  }

  Future<ElizeAssistantReply> ask({
    required String message,
    required String token,
    Map<String, dynamic>? context,
  }) async {
    final trimmedMessage = message.trim();
    if (trimmedMessage.isEmpty) {
      throw const ElizeAssistantException(
          'Escribe una pregunta para continuar.');
    }
    final payload = {
      'message': trimmedMessage,
      if (context != null && context.isNotEmpty) 'context': context,
    };
    if (utf8.encode(jsonEncode(payload)).length > 32 * 1024) {
      throw const ElizeAssistantException(
        'Tu mensaje es demasiado largo. Puedes resumirlo e intentarlo de nuevo.',
      );
    }
    if (token.trim().isEmpty) {
      _trace('request_aborted', 'Session token missing; POST not sent');
      throw const ElizeAssistantException(
        'Tu sesión no está disponible. Vuelve a iniciar sesión para conversar con Elize.',
      );
    }

    _trace(
      'request_started',
      'POST $_chatPath; token_present=true; context_present=${context != null && context.isNotEmpty}',
    );
    _diagnostic(
      'request',
      jsonEncode({
        'method': 'POST',
        'url': '$assistantBaseUrl$_chatPath',
        'headers': {
          'Authorization': 'Bearer [REDACTED]',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        'payload': payload,
      }),
    );
    try {
      final response = await post(
        '$assistantBaseUrl$_chatPath',
        payload,
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer ${token.trim()}',
          HttpHeaders.contentTypeHeader: 'application/json',
          HttpHeaders.acceptHeader: 'application/json',
        },
      );
      _trace('response_received', 'HTTP ${response.statusCode}');
      _diagnostic(
        'response',
        jsonEncode({
          'statusCode': response.statusCode,
          'statusText': response.statusText,
          'bodyType': response.body.runtimeType.toString(),
          'body': _bodyPreview(response.body),
        }),
      );

      final body = _asMap(response.body);
      final reply = body?['reply']?.toString().trim();

      if (response.statusCode == 200) {
        if (reply == null || reply.isEmpty) {
          _trace('invalid_response', 'HTTP 200 without reply');
          throw const ElizeAssistantException(
            'No recibí una respuesta esta vez. Inténtalo de nuevo en un momento.',
          );
        }
        final missingValue = body?['missing'];
        final missing = missingValue is List
            ? missingValue.map((value) => value.toString()).toList()
            : const <String>[];
        return ElizeAssistantReply(text: reply, missing: missing);
      }

      // If the API provides a user-facing reply, preserve it as specified by
      // the integration contract. Never show the raw technical `error` field.
      if (reply != null && reply.isNotEmpty) {
        throw ElizeAssistantException(reply);
      }
      throw ElizeAssistantException(_messageForStatus(response.statusCode));
    } on ElizeAssistantException catch (error, stackTrace) {
      _diagnostic('api_exception', '${error.message}\n$stackTrace');
      rethrow;
    } on TimeoutException catch (error, stackTrace) {
      _diagnostic('timeout', '$error\n$stackTrace');
      _trace('request_timeout', 'Timed out after 30 seconds');
      throw const ElizeAssistantException(
        'Elize está tardando más de lo esperado. Inténtalo nuevamente en un momento.',
      );
    } on SocketException catch (error, stackTrace) {
      _diagnostic('socket_exception', '$error\n$stackTrace');
      _trace('network_error', 'SocketException');
      throw const ElizeAssistantException(
        'No pudimos conectar con Elize. Revisa tu conexión e inténtalo de nuevo.',
      );
    } on HttpException catch (error, stackTrace) {
      _diagnostic('http_exception', '$error\n$stackTrace');
      _trace('network_error', 'HttpException');
      throw const ElizeAssistantException(
        'El servicio de Elize no está disponible por ahora. Inténtalo más tarde.',
      );
    } catch (error, stackTrace) {
      _diagnostic('unexpected_exception', '$error\n$stackTrace');
      _trace('request_error', 'Unexpected client or response error');
      throw const ElizeAssistantException(
        'El servicio de Elize no está disponible por ahora. Inténtalo más tarde.',
      );
    }
  }

  void _diagnostic(String stage, String details) {
    if (!kDebugMode) return;
    const maxLogLength = 6000;
    final visibleDetails = details.length > maxLogLength
        ? '${details.substring(0, maxLogLength)}… [truncated]'
        : details;
    debugPrint('[ELIZE_AI_DETAIL] $stage: $visibleDetails');
  }

  String _bodyPreview(dynamic body) {
    if (body == null) return 'null';
    try {
      return body is String ? body : jsonEncode(body);
    } catch (_) {
      return body.toString();
    }
  }

  void _trace(String action, String details) {
    debugPrint('[ELIZE_AI] $action: $details');
    unawaited(_persistTrace(action, details));
  }

  Future<void> _persistTrace(String action, String details) async {
    try {
      await AppErrorLog.record(
        process: 'elize_ai',
        action: action,
        error: details,
      );
    } catch (error) {
      debugPrint('[ELIZE_AI] Could not save local diagnostic: $error');
    }
  }

  Map<String, dynamic>? _asMap(dynamic body) {
    if (body is Map<String, dynamic>) return body;
    if (body is Map) return body.map((key, value) => MapEntry('$key', value));
    return null;
  }

  String _messageForStatus(int? statusCode) => switch (statusCode) {
        400 =>
          'No pude entender la solicitud. Prueba escribir tu pregunta de otra forma.',
        401 =>
          'Tu sesión necesita actualizarse. Vuelve a iniciar sesión e inténtalo de nuevo.',
        403 => 'No tienes acceso a esta consulta por ahora.',
        405 =>
          'El servicio de Elize está en mantenimiento. Inténtalo más tarde.',
        413 =>
          'Tu mensaje es demasiado largo. Puedes resumirlo e intentarlo de nuevo.',
        502 ||
        503 =>
          'El servicio de Elize no está disponible por ahora. Inténtalo más tarde.',
        504 =>
          'Elize está tardando más de lo esperado. Inténtalo nuevamente en un momento.',
        _ =>
          'No pudimos obtener una respuesta de Elize. Inténtalo nuevamente más tarde.',
      };
}
