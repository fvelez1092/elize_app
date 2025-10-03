import 'dart:convert';

import 'package:elize/app/data/models/representative/pasarela/dw_token_cardrsp.dart';
import 'package:elize/app/data/providers/representative/pasarela/dataweb.dart';
import 'package:elize/app/helpers/error_management_helper.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/representative/pasarela/info-customer/widgets/loading_data.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

/// Controller para la vista principal del módulo de pasarela de pagos
///
/// RESPONSABILIDADES:
/// - Gestionar registro y selección de tarjetas tokenizadas
/// - Coordinar navegación entre vistas del módulo de pasarela
/// - Manejar respuestas de tokenización y pagos
///
/// FLUJOS:
/// 1. registerCard(): Registra nueva tarjeta (código comentado, pendiente activación)
/// 2. openCard(): Abre pantalla de selección de tarjetas tokenizadas
class PasarelaController extends GetxController {
  final _logger = Logger();

  // ═══════════════════════════════════════════════════════════════════════════
  // VARIABLES REACTIVAS
  // ═══════════════════════════════════════════════════════════════════════════

  /// Respuesta de tokenización de tarjeta
  DWTokenCardRsp? tokenRsp;

  /// Indica si se está usando una tarjeta tokenizada para el pago
  final isToken = false.obs;

  // ═══════════════════════════════════════════════════════════════════════════
  // MÉTODOS DE REGISTRO DE TARJETAS
  // ═══════════════════════════════════════════════════════════════════════════

  /// Registra una nueva tarjeta en el sistema de tokenización
  ///
  /// NOTA: Método parcialmente implementado, código de procesamiento comentado
  /// TODO: Activar flujo completo cuando esté listo el backend
  Future<void> registerCard() async {
    try {
      // Mostrar loading
      showDialog(
        context: Get.context!,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return const LoadingData(textLoading: "Cargando...");
        },
      );

      // Obtener Checkout ID para tokenización
      await DataWeb.TokenCheckOutId();

      // TODO: Implementar flujo completo de tokenización
      // El siguiente código está comentado porque requiere activación del backend
      
      // Cerrar loading (temporal mientras se activa el flujo completo)
      if (Get.isDialogOpen ?? false) {
        Navigator.pop(Get.context!);
      }

      /* CÓDIGO COMENTADO - FLUJO COMPLETO DE TOKENIZACIÓN:
      
      // Enviar token true para que se registre la tarjeta y devuelva el token
      DWStatusRsp status = await DataWeb.ProcessPayment(
        rsp.checkoutId ?? "", 
        0, 
        isToken: true
      );

      // Tokenizar
      if (status.CodRsp == "000.100.112" && (status.ResultId?.length ?? 0) > 0) {
        TokenizeCart tokenize = TokenizeCart(
          cardBin: status.CardBin!,
          cardBrand: status.CardBrand!,
          cardHolder: status.CardHolder!,
          cardLast4: status.CardLast4!,
          resultId: status.ResultId!
        );
        
        GlobalMemory.to.boxTarjetas.write(
          status.ResultId!, 
          json.encode(tokenize.getParams())
        );
      }
      
      String mensajePopUp = "idTrx: ${status.ResultId ?? ""}\n\n"
          "ResultCode: ${status.ResultCode ?? ""}\n\n"
          "ResultDescription: ${status.ResultDescription ?? ""}\n\n"
          "DetailExtDesc: ${status.DetailExtDesc ?? ""}\n\n"
          "DetailAuth: ${status.DetailAuth ?? "--"}";

      Navigator.pop(Get.context!);
      DataWebDialog.of(Get.context!).infoDialog(
        title: "Respuesta", 
        description: mensajePopUp
      );
      */
    } catch (e, st) {
      // Cerrar loading si está abierto
      if (Get.isDialogOpen ?? false) {
        Navigator.pop(Get.context!);
      }

      if (kDebugMode) {
        _logger.e('Error en registerCard', error: e, stackTrace: st);
      }

      await ErrorManagementHelper.reportErrorToServer(
        error: e.toString(),
        stackTrace: st.toString(),
        action: 'register_card',
        process: 'pasarela_tokenizacion',
        token: Get.find<DashboardController>().modules.token,
        category: ErrorCategory.business,
      );

      // Mostrar error al usuario con GetX
      Get.dialog(
        AlertDialog(
          title: const Text('Error'),
          content: const Text('No se pudo registrar la tarjeta. Intenta nuevamente.'),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('CERRAR'),
            ),
          ],
        ),
      );
    }
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // MÉTODOS DE GESTIÓN DE TARJETAS TOKENIZADAS
  // ═══════════════════════════════════════════════════════════════════════════

  /// Abre la pantalla de selección de tarjetas tokenizadas
  ///
  /// Permite al usuario:
  /// - Ver sus tarjetas guardadas
  /// - Seleccionar una tarjeta para pagar
  /// - Agregar nueva tarjeta
  ///
  /// Resultado: Actualiza [isToken] a true si se selecciona una tarjeta válida
  Future<void> openCard() async {
    try {
      // Navegar a pantalla de tokenización
      // TODO: Agregar ruta en app_routes.dart si no existe
      final value = await Get.toNamed('/tokenize');

      if (value == null) {
        // Usuario canceló o cerró la pantalla
        return;
      }

      // Parsear respuesta
      tokenRsp = DWTokenCardRsp.fromJson(jsonDecode(jsonEncode(value)));

      // Evaluar resultado
      if (tokenRsp?.codRsp == "OK" && (tokenRsp?.resultId ?? "").isNotEmpty) {
        // Tarjeta seleccionada correctamente
        isToken.value = true;
        
        // Mostrar confirmación
        Get.snackbar(
          'Éxito',
          'Tarjeta seleccionada correctamente',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );
      } else if (tokenRsp?.codRsp == "ERR") {
        // Error en selección de tarjeta
        _showErrorDialog(
          title: 'Error',
          message: tokenRsp?.msjRsp ?? 'Error desconocido al seleccionar tarjeta',
        );
      } else {
        // Otro estado
        _showSuccessDialog(
          title: 'Información',
          message: tokenRsp?.msjRsp ?? 'Operación completada',
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        _logger.e('Error en openCard', error: e, stackTrace: st);
      }

      await ErrorManagementHelper.reportErrorToServer(
        error: e.toString(),
        stackTrace: st.toString(),
        action: 'open_card_selection',
        process: 'pasarela_seleccion_tarjeta',
        token: Get.find<DashboardController>().modules.token,
        category: ErrorCategory.userInterface,
      );

      _showErrorDialog(
        title: 'Error',
        message: 'No se pudo procesar la selección de tarjeta',
      );
    }
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // MÉTODOS HELPER (UI)
  // ═══════════════════════════════════════════════════════════════════════════

  /// Muestra un diálogo de error usando GetX
  void _showErrorDialog({required String title, required String message}) {
    Get.dialog(
      AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.red),
            const SizedBox(width: 8),
            Text(title),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('CERRAR'),
          ),
        ],
      ),
    );
  }

  /// Muestra un diálogo de éxito usando GetX
  void _showSuccessDialog({required String title, required String message}) {
    Get.dialog(
      AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.check_circle_outline, color: Colors.green),
            const SizedBox(width: 8),
            Text(title),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            style: TextButton.styleFrom(foregroundColor: Colors.green),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
