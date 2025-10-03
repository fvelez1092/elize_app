import 'dart:convert';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/pasarela/customer.dart';
import 'package:elize/app/data/models/representative/pasarela/dw_delete_card.dart';
import 'package:elize/app/data/models/representative/pasarela/dw_token_cardrsp.dart';
import 'package:elize/app/data/models/representative/pasarela/dw_token_checkout_req.dart';
import 'package:elize/app/data/models/representative/pasarela/tokenize_cart.dart';
import 'package:elize/app/data/providers/representative/pasarela/dataweb.dart';
import 'package:elize/app/helpers/error_management_helper.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/representative/pasarela/info-customer/widgets/loading_data.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

/// Controller para gestión de tarjetas tokenizadas
///
/// RESPONSABILIDADES:
/// - Cargar tarjetas guardadas del usuario
/// - Eliminar tarjetas tokenizadas
/// - Procesar pagos con tarjetas guardadas
/// - Gestionar UI de selección de tarjetas
///
/// FLUJO:
/// 1. loadData(): Carga tarjetas desde GetStorage
/// 2. Usuario selecciona tarjeta o elimina
/// 3. deleteCard(): Elimina de servidor y storage local
/// 4. openPaymentGatewayToken(): Procesa pago con tarjeta seleccionada
class TokenizeController extends GetxController {
  final _logger = Logger();

  // ══════════════════════════════════════════════════════════════════════════════
  // VARIABLES REACTIVAS
  // ══════════════════════════════════════════════════════════════════════════════

  final isLoading = true.obs;
  final cards = <Map<String, dynamic>>[].obs;

  // Máscaras para ocultar datos sensibles
  final String cardEnmas = " XXXX XXXX ";
  final String dateEnmas = "XX/XX";
  final String cvvEnmas = "XXX";

  @override
  void onInit() async {
    await loadData();
    super.onInit();
  }

  /// Carga tarjetas tokenizadas desde GetStorage
  ///
  /// Busca todas las claves en el storage que representen tarjetas,
  /// las decodifica y crea objetos para mostrar en UI.
  ///
  /// Si no hay tarjetas, cierra la vista con mensaje de error.
  Future<void> loadData() async {
    try {
      final boxTarjetas = GlobalMemory.to.boxTarjetas;
      final allKeys = boxTarjetas.getKeys();

      // Todas las claves en boxTarjetas son tarjetas tokenizadas
      final cardKeys = allKeys.toList();

      if (cardKeys.isNotEmpty) {
        for (final key in cardKeys) {
          try {
            final cardData = boxTarjetas.read(key);
            if (cardData != null) {
              final tokenizeCart = TokenizeCart.fromJson(
                json.decode(cardData)
              );
              
              final cardParams = <String, dynamic>{
                'cardNumber': tokenizeCart.cardBin + cardEnmas + tokenizeCart.cardLast4,
                'expiryDate': dateEnmas,
                'cardHolderName': tokenizeCart.cardHolder,
                'cvvCode': cvvEnmas,
                'resultId': tokenizeCart.resultId,
              };
              
              cards.add(cardParams);
              _logger.i('''
              TARJETA CARGADA:
               • Holder: ${tokenizeCart.cardHolder}
               • Last4: ${tokenizeCart.cardLast4}
               • Token: ${tokenizeCart.resultId}
              ''');
            }
          } catch (e) {
            _logger.w('''
            ERROR al decodificar tarjeta:
             • Key: $key
             • Error: $e
            ''');
            // Continuar con las demás tarjetas
            continue;
          }
        }
        isLoading.value = false;
      } else {
        isLoading.value = false;
        final tokenRsp = DWTokenCardRsp(
          codRsp: 'ERR',
          msjRsp: 'No posee tarjetas almacenadas',
          resultId: '',
        );
        Navigator.of(Get.context!).pop(tokenRsp.getParams());
      }
    } catch (e, st) {
      if (kDebugMode) {
        _logger.e('''
        ERROR CRÍTICO en loadData():
         • Error: $e
         • Stack: $st
        ''');
      }
      
      await ErrorManagementHelper.reportErrorToServer(
        error: e.toString(),
        action: 'cargar_tarjetas_tokenizadas',
        process: 'TokenizeController.loadData',
        token: Get.find<DashboardController>().modules.token,
        stackTrace: st.toString(),
      );
      
      isLoading.value = false;
      
      Get.dialog(
        AlertDialog(
          title: const Text('Error'),
          content: Text('No se pudieron cargar las tarjetas: ${e.toString()}'),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('Cerrar'),
            ),
          ],
        ),
      );
    }
  }

  /// Elimina una tarjeta tokenizada
  ///
  /// [idCard] Token/ID de la tarjeta a eliminar
  ///
  /// 1. Llama al servidor para eliminar el token
  /// 2. Si es exitoso, elimina del storage local
  /// 3. Cierra la vista con resultado
  Future<void> deleteCard(String idCard) async {
    try {
      // Mostrar loading
      Get.dialog(
        const AlertDialog(
          title: Text('Eliminando tarjeta'),
          content: Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 16),
              Text('Espere por favor...'),
            ],
          ),
        ),
        barrierDismissible: false,
      );

      final req = DWDeleteCard(cardId: idCard);
      final rsp = await DataWeb.TokenDeleteCard(req);
      
      DWTokenCardRsp tokenRsp;
      
      if (Get.isDialogOpen ?? false) {
        Get.back(); // Cerrar loading
      }

      if (rsp.result?.code == '000.200.100') {
        final boxTarjetas = GlobalMemory.to.boxTarjetas;
        
        if (boxTarjetas.hasData(idCard)) {
          await boxTarjetas.remove(idCard);
          tokenRsp = DWTokenCardRsp(
            codRsp: 'OK',
            msjRsp: 'Tarjeta eliminada correctamente',
            resultId: '',
          );
          
          _logger.i('''
          TARJETA ELIMINADA:
           • Token: $idCard
           • Storage: Eliminado
          ''');
        } else {
          tokenRsp = DWTokenCardRsp(
            codRsp: 'WARN',
            msjRsp: 'Tarjeta eliminada del servidor pero no existía en el dispositivo',
            resultId: '',
          );
          
          _logger.w('Tarjeta $idCard eliminada del servidor pero no existía localmente');
        }
      } else {
        tokenRsp = DWTokenCardRsp(
          codRsp: 'ERR',
          msjRsp: rsp.result?.description ?? 'Error al eliminar la tarjeta',
          resultId: '',
        );
        
        _logger.e('''
        ERROR al eliminar tarjeta:
         • Token: $idCard
         • Code: ${rsp.result?.code}
         • Description: ${rsp.result?.description}
        ''');
      }

      // Cerrar vista con resultado
      Navigator.of(Get.context!).pop();
      Navigator.of(Get.context!).pop(tokenRsp.getParams());
      
    } catch (e, st) {
      if (kDebugMode) {
        _logger.e('''
        ERROR CRÍTICO en deleteCard():
         • Token: $idCard
         • Error: $e
         • Stack: $st
        ''');
      }
      
      await ErrorManagementHelper.reportErrorToServer(
        error: e.toString(),
        action: 'eliminar_tarjeta_tokenizada',
        process: 'TokenizeController.deleteCard',
        token: Get.find<DashboardController>().modules.token,
        stackTrace: st.toString(),
      );
      
      if (Get.isDialogOpen ?? false) {
        Get.back(); // Cerrar loading si está abierto
      }
      
      Get.dialog(
        AlertDialog(
          title: const Text('Error'),
          content: Text('No se pudo eliminar la tarjeta: ${e.toString()}'),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('Cerrar'),
            ),
          ],
        ),
      );
    }
  }

  /// Procesa un pago usando una tarjeta tokenizada
  ///
  /// [customer] Información del cliente
  /// [base0] Monto base sin impuestos
  /// [base12] Monto base gravado con IVA
  /// [iva] Monto del IVA
  /// [total] Monto total a cobrar
  /// [tpayment] Tipo de pago (corriente/diferido)
  /// [tokenRsp] Token de la tarjeta a usar
  Future<void> openPaymentGatewayToken(
    Customer customer,
    double base0,
    double base12,
    double iva,
    double total,
    int tpayment,
    DWTokenCardRsp tokenRsp,
  ) async {
    try {
      // Mostrar loading
      showDialog(
        context: Get.context!,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return const LoadingData(
            textLoading: 'Procesando pago...',
          );
        },
      );

      final req = DWTokenCheckOutReq(
        ClienteDocId: customer.ci,
        ClienteEmail: customer.email,
        // TODO: Obtener IP real del cliente
        ClienteIP: '192.168.1.1',
        ClientePApellido: customer.last_name,
        ClientePNombre: customer.first_name,
        Credito_Meses: 0,
        Credito_Tipo: tpayment,
        EnvioDireccion: customer.address,
        Valor_Base0: double.parse(base0.toStringAsFixed(2)),
        Valor_BaseImp: double.parse(base12.toStringAsFixed(2)),
        Valor_IVA: double.parse(iva.toStringAsFixed(2)),
        Valor_Total: double.parse(total.toStringAsFixed(2)),
        Token: tokenRsp.resultId ?? '',
      );

      _logger.i('''
      PROCESANDO PAGO CON TOKEN:
       • Cliente: ${customer.first_name} ${customer.last_name}
       • Total: \$${total.toStringAsFixed(2)}
       • Token: ${tokenRsp.resultId}
      ''');

      final status = await DataWeb.TokenProcessPayment(req);
      
      Get.back(); // Cerrar loading

      final mensajePopUp = '''
      ID Transacción: ${status.ResultId ?? 'N/A'}
      
      Código: ${status.ResultCode ?? 'N/A'}
      
      Descripción: ${status.ResultDescription ?? 'N/A'}
      
      Detalle: ${status.DetailExtDesc ?? 'N/A'}
      
      Autorización: ${status.DetailAuth ?? 'N/A'}
      ''';

      _logger.i('''
      RESULTADO PAGO CON TOKEN:
       • ResultId: ${status.ResultId}
       • ResultCode: ${status.ResultCode}
       • Description: ${status.ResultDescription}
      ''');

      // Mostrar resultado con GetX
      Get.dialog(
        AlertDialog(
          title: const Text('Resultado del Pago'),
          content: SingleChildScrollView(
            child: Text(mensajePopUp),
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('Cerrar'),
            ),
          ],
        ),
      );
      
    } catch (e, st) {
      if (kDebugMode) {
        _logger.e('''
        ERROR CRÍTICO en openPaymentGatewayToken():
         • Cliente: ${customer.first_name} ${customer.last_name}
         • Total: \$${total.toStringAsFixed(2)}
         • Error: $e
         • Stack: $st
        ''');
      }
      
      await ErrorManagementHelper.reportErrorToServer(
        error: e.toString(),
        action: 'procesar_pago_token',
        process: 'TokenizeController.openPaymentGatewayToken',
        token: Get.find<DashboardController>().modules.token,
        stackTrace: st.toString(),
      );
      
      Get.back(); // Cerrar loading si está abierto
      
      Get.dialog(
        AlertDialog(
          title: const Text('Error'),
          content: Text('No se pudo procesar el pago: ${e.toString()}'),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('Cerrar'),
            ),
          ],
        ),
      );
    }
  }

  @override
  void onClose() {
    cards.clear();
    super.onClose();
  }
}
