import 'dart:convert';

import 'package:elize/app/config/payment_config.dart';
import 'package:elize/app/data/models/representative/pasarela/colors_ios.dart';
import 'package:elize/app/data/models/representative/pasarela/dw_checkout_req.dart';
import 'package:elize/app/data/models/representative/pasarela/dw_checkout_rsp.dart';
import 'package:elize/app/data/models/representative/pasarela/dw_delete_card.dart';
import 'package:elize/app/data/models/representative/pasarela/dw_status_req.dart';
import 'package:elize/app/data/models/representative/pasarela/dw_status_rsp.dart';
import 'package:elize/app/data/models/representative/pasarela/dw_token_checkout_req.dart';
import 'package:elize/app/data/models/representative/pasarela/status_transaction_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/helpers/error_management_helper.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

/// Provider centralizado para integración con pasarela de pagos DataWeb/TIA
///
/// ARQUITECTURA:
/// - Comunicación con API de pasarela externa para procesar pagos
/// - Integración nativa mediante MethodChannel para UI de pago seguro
/// - Soporte para tokenización de tarjetas (guardar tarjetas para pagos futuros)
/// - Gestión de ambientes: desarrollo y producción
///
/// FLUJOS PRINCIPALES:
/// 1. Obtener Checkout ID -> Abrir pasarela nativa -> Verificar transacción
/// 2. Tokenizar tarjeta -> Guardar token -> Pagar con token guardado
/// 3. Eliminar tarjeta tokenizada del sistema
class DataWeb {
  static final _logger = Logger();
  
  // ════════════════════════════════════════════════════════════════════════
  // CONFIGURACIÓN DE AMBIENTES - AHORA USA PaymentConfig
  // ════════════════════════════════════════════════════════════════════════
  
  /// ⚠️ DEPRECADO: Estas constantes fueron reemplazadas por PaymentConfig
  /// Para alternar entre testing/producción, cambiar PaymentConfig.currentEnvironment
  /// Ver: lib/app/config/payment_config.dart línea 54
  
  // Las siguientes constantes se mantienen comentadas como referencia histórica:
  // static const urlBase = "api-uplink.tia.com.ec"; // Ahora: PaymentConfig.baseUrl (producción)
  // static const urlBaseDev = "192.168.100.129"; // Ahora: PaymentConfig.baseUrl (testing)
  // static const headerApi = {...}; // Ahora: PaymentConfig.headers (producción)
  // static const headerApiDev = {...}; // Ahora: PaymentConfig.headers (testing)
  
  static const platform = MethodChannel("com.elize.app.paymentMethod");

  // ══════════════════════════════════════════════════════════════════════════════
  // MÉTODOS DE OBTENCIÓN DE CHECKOUT ID
  // ══════════════════════════════════════════════════════════════════════════════

  /// Obtiene el Checkout ID desde el servidor Elize para iniciar proceso de pago
  ///
  /// [token] Token de autenticación del usuario
  /// [idPersonaEstudiante] ID del estudiante asociado al pago
  /// [idPersona] ID del representante que realiza el pago
  /// [req] Objeto con los datos del pago (monto, conceptos, etc.)
  ///
  /// Resultado: DWCheckOutRsp con el checkoutId necesario para abrir la pasarela
  static Future<DWCheckOutRsp> getCheckOutId({
    required String token,
    required int idPersonaEstudiante,
    required int idPersona,
    required DWCheckOutReq req,
  }) async {
    try {
      // Construye URI usando PaymentConfig (formerly: urlBaseDev con puerto 3100)
      final uri = PaymentConfig.buildUriWithPort(
        path: "${RepresentativeEndpoints.billing}/checkoutId",
        customPort: 3100, // formerly: hardcoded port 3100
        queryParameters: {
          'idpersona_estudiante': idPersonaEstudiante.toString(),
          'idpersona': idPersona.toString(),
        },
      );

      _logger.i('''
SOLICITANDO CHECKOUT ID:
 • URL: $uri
 • Estudiante: $idPersonaEstudiante
 • Persona: $idPersona
''');

      final response = await http.post(
        uri,
        headers: {"x-access-token": token},
        body: req.getParams(),
      );

      if (response.statusCode == 200) {
        final checkoutRsp = DWCheckOutRsp.fromJson(
          jsonDecode(utf8.decode(response.bodyBytes)),
        );
        _logger.i('✓ Checkout ID obtenido exitosamente');
        return checkoutRsp;
      } else {
        _logger.e('''
ERROR AL OBTENER CHECKOUT ID:
 • Status: ${response.statusCode}
 • Body: ${response.body}
''');
        throw Exception('Error obteniendo CheckOut: ${response.statusCode}');
      }
    } catch (e, st) {
      _logger.e('''
EXCEPCIÓN EN getCheckOutId:
 • Error: $e
 • Stack: $st
''');

      // Reportar error al servidor para monitoreo
      await ErrorManagementHelper.reportErrorToServer(
        error: e.toString(),
        stackTrace: st.toString(),
        action: 'get_checkout_id',
        process: 'pasarela_pago',
        token: token,
        category: ErrorCategory.network,
        additionalData: {
          'idPersonaEstudiante': idPersonaEstudiante,
          'idPersona': idPersona,
        },
      );

      throw Exception('Error obteniendo CheckOut: $e');
    }
  }

  /// Obtiene el Checkout ID directamente desde el servidor DataWeb/TIA para tokenización
  ///
  /// NOTA: Este método se usa cuando se quiere registrar una tarjeta
  /// sin realizar un pago inmediato (tokenización pura)
  ///
  /// Resultado: DWCheckOutRsp con checkoutId para tokenizar tarjeta
  static Future<DWCheckOutRsp> TokenCheckOutId() async {
    try {
      // Construye URI HTTPS usando PaymentConfig (formerly: urlBaseDev con path /msdkApi.php/token_create)
      // Como PaymentConfig.port es null en testing, buildUri() usará https automáticamente
      final uri = Uri.https(
        PaymentConfig.baseUrl, // formerly: urlBaseDev
        "/msdkApi.php/token_create",
      );

      _logger.i('Solicitando Token Checkout ID desde DataWeb');

      // Usa headers desde PaymentConfig (formerly: headerApiDev)
      final response = await http.get(uri, headers: PaymentConfig.headers);

      if (response.statusCode == 200) {
        final checkoutRsp = DWCheckOutRsp.fromJson(
          jsonDecode(utf8.decode(response.bodyBytes)),
        );
        _logger.i('✓ Token Checkout ID obtenido');
        return checkoutRsp;
      } else {
        _logger.e('Error en TokenCheckOutId: ${response.statusCode}');
        throw Exception('Error obteniendo CheckOut de tokenización');
      }
    } catch (e, st) {
      _logger.e('Excepción en TokenCheckOutId: $e\n$st');

      // Reportar error (sin token de usuario ya que es operación de tokenización)
      await ErrorManagementHelper.reportErrorToServer(
        error: e.toString(),
        stackTrace: st.toString(),
        action: 'token_checkout_id',
        process: 'pasarela_tokenizacion',
        token: '', // Token vacío para operaciones de tokenización
        category: ErrorCategory.network,
      );

      throw Exception('Error obteniendo CheckOut: $e');
    }
  }

  // ══════════════════════════════════════════════════════════════════════════════
  // MÉTODOS DE TOKENIZACIÓN Y GESTIÓN DE TARJETAS
  // ══════════════════════════════════════════════════════════════════════════════

  /// Procesa un pago con tarjeta tokenizada (previamente guardada)
  ///
  /// FLUJO: No abre UI de pasarela, usa directamente el token de la tarjeta guardada
  ///
  /// [req] Objeto con registrationId (token de tarjeta) y datos de pago
  ///
  /// Resultado: DWStatusRsp con el estado de la transacción
  static Future<DWStatusRsp> TokenProcessPayment(DWTokenCheckOutReq req) async {
    try {
      // Construye URI HTTPS usando PaymentConfig (formerly: urlBaseDev)
      final uri = Uri.https(
        PaymentConfig.baseUrl, // formerly: urlBaseDev
        "/msdkApi.php/token_payment",
        req.getParams(),
      );

      _logger.i('''
PROCESANDO PAGO CON TARJETA TOKENIZADA:
 • URL: $uri
''');

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        _logger.i('✓ Pago con tarjeta tokenizada procesado');
        return DWStatusRsp.fromJson(
          jsonDecode(utf8.decode(response.bodyBytes)),
        );
      } else {
        _logger.e('Error en TokenProcessPayment: ${response.statusCode}');
        throw Exception('Error procesando pago con tarjeta tokenizada');
      }
    } catch (e, st) {
      _logger.e('Excepción en TokenProcessPayment: $e\n$st');

      await ErrorManagementHelper.reportErrorToServer(
        error: e.toString(),
        stackTrace: st.toString(),
        action: 'token_process_payment',
        process: 'pasarela_pago_tokenizado',
        token: '', // Token de API, no de usuario
        category: ErrorCategory.business,
      );

      throw Exception('Error procesando pago: $e');
    }
  }

  /// Elimina una tarjeta tokenizada del sistema
  ///
  /// [req] Objeto con registrationId de la tarjeta a eliminar
  ///
  /// Resultado: DWCheckOutRsp con confirmación de eliminación
  static Future<DWCheckOutRsp> TokenDeleteCard(DWDeleteCard req) async {
    try {
      // Construye URI HTTPS usando PaymentConfig (formerly: urlBaseDev)
      final uri = Uri.https(
        PaymentConfig.baseUrl, // formerly: urlBaseDev
        "/msdkApi.php/token_delete",
        req.getParams(),
      );

      _logger.i('Eliminando tarjeta tokenizada');

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        _logger.i('✓ Tarjeta eliminada exitosamente');
        return DWCheckOutRsp.fromJson(jsonDecode(response.body));
      } else {
        _logger.e('Error eliminando tarjeta: ${response.statusCode}');
        throw Exception('Error eliminando tarjeta tokenizada');
      }
    } catch (e, st) {
      _logger.e('Excepción en TokenDeleteCard: $e\n$st');

      await ErrorManagementHelper.reportErrorToServer(
        error: e.toString(),
        stackTrace: st.toString(),
        action: 'token_delete_card',
        process: 'pasarela_gestion_tarjetas',
        token: '',
        category: ErrorCategory.business,
      );

      throw Exception('Error eliminando tarjeta: $e');
    }
  }

  // ══════════════════════════════════════════════════════════════════════════════
  // MÉTODOS DE PROCESAMIENTO DE PAGOS (PLATFORM CHANNEL + VERIFICACIÓN)
  // ══════════════════════════════════════════════════════════════════════════════

  /// Procesa un pago abriendo la UI nativa de pasarela y verificando resultado
  ///
  /// FLUJO COMPLETO:
  /// 1. Abre MethodChannel nativo con pasarela de pago (Android/iOS)
  /// 2. Usuario ingresa datos de tarjeta en UI nativa segura
  /// 3. Cierra pasarela automáticamente al completar
  /// 4. Consulta estado de transacción al servidor Elize
  ///
  /// [checkoutId] ID de checkout obtenido previamente
  /// [tpayment] Tipo de pago (0=normal, 1=diferido)
  /// [idPersonaEstudiante] ID del estudiante
  /// [idPersona] ID del representante
  /// [token] Token de autenticación
  /// [isToken] Si es true, permite tokenizar tarjeta para pagos futuros
  ///
  /// Resultado: StatusTransactionResponseModel con estado final de la transacción
  static Future<StatusTransactionResponseModel> ProcessPayment(
    String checkoutId,
    int tpayment, {
    required int idPersonaEstudiante,
    required int idPersona,
    required String token,
    bool isToken = false,
  }) async {
    // Configuración de pasarela para ambiente LIVE (producción)
    final payParams = <String, String>{
      'Config_Ambiente': 'LIVE',
      'Config_Brands': 'VISA,MASTER,AMEX,DINERS,DISCOVER',
      'Config_MostrarTotal': 'true',
      'Config_SkipCVV': 'true',
      'Config_Tokenize': '0',
      'Pago_Diferidos': '3,6,9',
      'Estilo_Tema': 'Dark',
      'Estilo_Idioma': 'es_ES',
      'Config_TipoPayment': '0',
    };

    // Configuración de colores para la UI nativa
    final colors = ColorsChechout(
      primaryBackgroundColor: '#FFFFFF',
      primaryForegroundColor: '#000000',
      confirmationButtonColor: '#0095FF',
      confirmationButtonTextColor: '#FFFFFF',
      errorColor: '#FF0000',
      separatorColor: '#E1E1E1',
      navigationBarTintColor: '#FFFFFF',
      navigationBarBackgroundColor: '#0095FF',
      navigationBarTextAttributes: '#FFFFFF',
      navigationItemTextAttributes: '#FFFFFF',
      cellHighlightedBackgroundColor: '#0095FF',
      cellHighlightedTextColor: '#FFFFFF',
      primaryFont: 14.0,
      secondaryFont: 12.0,
      confirmationButtonFont: 15.0,
      errorFont: 12.0,
    );

    try {
      _logger.i('''
ABRIENDO PASARELA NATIVA:
 • CheckoutId: $checkoutId
 • Ambiente: LIVE
 • Tokenizar: $isToken
''');

      // Invoca MethodChannel nativo (abre UI de pasarela)
      await platform.invokeMethod('getPaymentMethod', <String, dynamic>{
        'checkoutId': checkoutId,
        'payParams': payParams,
        'colorParams': colors.toJson(),
        'isToken': isToken,
      });

      _logger.i('✓ Usuario completó flujo de pasarela');
    } on PlatformException catch (e) {
      _logger.e('''
ERROR EN PASARELA NATIVA:
 • Código: ${e.code}
 • Mensaje: ${e.message}
 • Detalles: ${e.details}
''');

      // Reportar error de pasarela nativa
      await ErrorManagementHelper.reportErrorToServer(
        error: 'Platform channel error: ${e.message}',
        stackTrace: 'Code: ${e.code}, Details: ${e.details}',
        action: 'process_payment_native',
        process: 'pasarela_ui_nativa',
        token: token,
        category: ErrorCategory.system,
        additionalData: {
          'checkoutId': checkoutId,
          'errorCode': e.code,
          'errorDetails': e.details?.toString() ?? 'N/A',
        },
      );

      // TODO: Implementar manejo específico por código de error
      return StatusTransactionResponseModel(
        ok: false,
        observacion: e.message ?? 'Error desconocido en pasarela',
      );
    }

    // Consultar estado final de transacción
    try {
      // Construye URI usando PaymentConfig (formerly: urlBaseDev con puerto 3100)
      final uri = PaymentConfig.buildUriWithPort(
        path: '/billetera/estadoTransaccion',
        customPort: 3100, // formerly: hardcoded port 3100
        queryParameters: {
          'checkoutId': checkoutId,
          'idpersona_estudiante': idPersonaEstudiante.toString(),
          'idpersona': idPersona.toString(),
        },
      );

      _logger.i('Consultando estado de transacción...');

      final response = await http.get(
        uri,
        headers: {'x-access-token': token},
      );

      if (response.statusCode == 200) {
        final result = StatusTransactionResponseModel.fromJson(
          jsonDecode(utf8.decode(response.bodyBytes)),
        );
        _logger.i('✓ Estado de transacción obtenido');
        return result;
      } else {
        _logger.w('Error HTTP al consultar estado: ${response.statusCode}');
        return StatusTransactionResponseModel(
          datos: DataResultTransaction(
            result: Resultt(
              code: 'ERR',
              description: 'Error en la petición HTTP: ${response.statusCode}',
            ),
          ),
        );
      }
    } catch (e, st) {
      _logger.e('''
EXCEPCIÓN AL VERIFICAR TRANSACCIÓN:
 • Error: $e
 • Stack: $st
''');

      await ErrorManagementHelper.reportErrorToServer(
        error: e.toString(),
        stackTrace: st.toString(),
        action: 'verify_transaction_status',
        process: 'pasarela_verificacion',
        token: token,
        category: ErrorCategory.network,
        additionalData: {
          'checkoutId': checkoutId,
          'idPersonaEstudiante': idPersonaEstudiante,
          'idPersona': idPersona,
        },
      );

      return StatusTransactionResponseModel(
        datos: DataResultTransaction(
          result: Resultt(code: 'ERR', description: e.toString()),
        ),
      );
    }
  }

  /// Procesa un pago en ambiente TEST y consulta estado desde DataWeb
  ///
  /// DIFERENCIAS con ProcessPayment:
  /// - Usa ambiente TEST en lugar de LIVE
  /// - SkipCVV = false (requiere CVV)
  /// - Tokenize = 1 (permite guardar tarjeta)
  /// - Consulta estado directamente desde servidor DataWeb/TIA
  ///
  /// NOTA: Este método parece ser para pruebas. Considerar eliminar en producción
  /// o unificar con ProcessPayment usando parámetro de ambiente.
  ///
  /// [checkoutId] ID de checkout
  /// [tpayment] Tipo de pago
  /// [isToken] Si permite tokenización
  ///
  /// Resultado: DWStatusRsp con estado de transacción
  static Future<DWStatusRsp> ProcessPaymentWithOutToken(
    String checkoutId,
    int tpayment, [
    bool isToken = false,
  ]) async {
    // Configuración para ambiente TEST
    final payParams = <String, String>{
      'Config_Ambiente': 'TEST',
      'Config_Brands': 'VISA,MASTER,AMEX,DINERS,DISCOVER',
      'Config_MostrarTotal': 'true',
      'Config_SkipCVV': 'false',
      'Config_Tokenize': '1',
      'Pago_Diferidos': '3,6,9',
      'Estilo_Tema': 'Dark',
      'Estilo_Idioma': 'es_ES',
      'Config_TipoPayment': '0',
    };

    final colors = ColorsChechout(
      primaryBackgroundColor: '#FFFFFF',
      primaryForegroundColor: '#000000',
      confirmationButtonColor: '#0095FF',
      confirmationButtonTextColor: '#FFFFFF',
      errorColor: '#FF0000',
      separatorColor: '#E1E1E1',
      navigationBarTintColor: '#FFFFFF',
      navigationBarBackgroundColor: '#0095FF',
      navigationBarTextAttributes: '#FFFFFF',
      navigationItemTextAttributes: '#FFFFFF',
      cellHighlightedBackgroundColor: '#0095FF',
      cellHighlightedTextColor: '#FFFFFF',
      primaryFont: 14.0,
      secondaryFont: 12.0,
      confirmationButtonFont: 15.0,
      errorFont: 12.0,
    );

    try {
      _logger.i('''
ABRIENDO PASARELA NATIVA (TEST):
 • CheckoutId: $checkoutId
 • Ambiente: TEST
''');

      await platform.invokeMethod('getPaymentMethod', <String, dynamic>{
        'checkoutId': checkoutId,
        'payParams': payParams,
        'colorParams': colors.toJson(),
        'isToken': isToken,
      });

      _logger.i('✓ Usuario completó flujo de pasarela TEST');
    } on PlatformException catch (e) {
      _logger.e('''
ERROR EN PASARELA TEST:
 • Código: ${e.code}
 • Mensaje: ${e.message}
''');
      // TODO: Implementar manejo específico de errores
    }

    // Consultar estado desde DataWeb
    try {
      final req = DWStatusReq(checkoutId: checkoutId);
      // Construye URI HTTPS usando PaymentConfig (formerly: urlBaseDev)
      final uri = Uri.https(
        PaymentConfig.baseUrl, // formerly: urlBaseDev
        '/msdkApi.php/status',
        req.getParams(),
      );

      _logger.i('Consultando estado desde DataWeb...');

      // Usa headers desde PaymentConfig (formerly: headerApiDev)
      final response = await http.get(uri, headers: PaymentConfig.headers);

      if (response.statusCode == 200) {
        _logger.i('✓ Estado obtenido desde DataWeb');
        return DWStatusRsp.fromJson(
          jsonDecode(utf8.decode(response.bodyBytes)),
        );
      } else {
        _logger.w('Error HTTP: ${response.statusCode}');
        return DWStatusRsp(
          CodRsp: 'ERR',
          MsjRsp: 'Error en la petición: ${response.statusCode}',
        );
      }
    } catch (e, st) {
      _logger.e('Excepción en ProcessPaymentWithOutToken: $e\n$st');

      await ErrorManagementHelper.reportErrorToServer(
        error: e.toString(),
        stackTrace: st.toString(),
        action: 'process_payment_test',
        process: 'pasarela_ambiente_test',
        token: '', // Sin token en ambiente test
        category: ErrorCategory.network,
        additionalData: {'checkoutId': checkoutId},
      );

      return DWStatusRsp(CodRsp: 'ERR', MsjRsp: e.toString());
    }
  }
}
