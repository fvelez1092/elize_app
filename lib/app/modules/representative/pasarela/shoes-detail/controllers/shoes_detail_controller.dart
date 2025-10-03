import 'package:elize/app/data/models/representative/pasarela/customer.dart';
import 'package:elize/app/data/models/representative/pasarela/dw_checkout_req.dart';
import 'package:elize/app/data/models/representative/pasarela/dw_token_cardrsp.dart';
import 'package:elize/app/data/models/representative/pasarela/dw_token_checkout_req.dart';
import 'package:elize/app/data/models/representative/pasarela/shoes.dart';
import 'package:elize/app/data/providers/representative/pasarela/dataweb.dart';
import 'package:elize/app/helpers/error_management_helper.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/representative/pasarela/info-customer/widgets/loading_data.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

/// Controller para detalles de productos y procesamiento de pagos
///
/// RESPONSABILIDADES:
/// - Mostrar detalles del producto/servicio a pagar
/// - Procesar pagos con checkout nuevo
/// - Procesar pagos con tarjetas tokenizadas
/// - Gestionar UI de confirmacion y resultados
///
/// FLUJO:
/// 1. Recibe producto (shoes) y datos de pago via argumentos
/// 2. Usuario confirma compra
/// 3. openPaymentGateway() o openPaymentGatewayToken() segun tipo
/// 4. Muestra resultado del pago
class ShoesDetailController extends GetxController {
  final _logger = Logger();

  // ============================================================================
  // PROPIEDADES
  // ============================================================================

  /// Producto/servicio a pagar
  late Shoes? shoes;

  /// Token de tarjeta guardada (si aplica)
  late DWTokenCardRsp? dwTokenCardRsp;

  /// Indica si se usa tarjeta tokenizada
  bool isToken = false;

  // ============================================================================
  // LIFECYCLE
  // ============================================================================

  @override
  void onInit() {
    shoes = Get.arguments["shoes"];
    dwTokenCardRsp = Get.arguments["dwTokenCardRsp"];
    isToken = Get.arguments["isToken"] ?? false;

    _logger.i('''
    ShoesDetailController inicializado:
     - Producto: ${shoes?.name ?? 'N/A'}
     - Total: \$${shoes?.total ?? 0}
     - Modo Token: $isToken
    ''');

    super.onInit();
  }

  // ============================================================================
  // METODOS DE PAGO
  // ============================================================================

  /// Procesa pago con checkout nuevo (tarjeta nueva)
  ///
  /// [customer] Informacion del cliente
  /// [shoes] Producto a pagar
  /// [tpayment] Tipo de pago (corriente/diferido)
  ///
  /// NOTA: Metodo actualmente comentado en codigo original.
  /// Se mantiene la estructura para reactivacion futura.
  Future<void> openPaymentGateway(
    Customer customer,
    Shoes shoes,
    int tpayment,
  ) async {
    try {
      _logger.i('''
      Iniciando pago con checkout nuevo:
       - Cliente: ${customer.first_name} ${customer.last_name}
       - Producto: ${shoes.name}
       - Total: \$${shoes.total}
       - Tipo pago: $tpayment
      ''');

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

      // TODO: Obtener IP real del cliente cuando se reactive este flujo
      const clientIp = '192.168.1.1';

      // ignore: unused_local_variable
      final req = DWCheckOutReq(
        ClienteDocId: customer.ci,
        ClienteEmail: customer.email,
        ClienteIP: clientIp,
        ClientePApellido: customer.last_name,
        ClientePNombre: customer.first_name,
        Credito_Meses: 0,
        Credito_Tipo: tpayment,
        EnvioDireccion: customer.address,
        Valor_Base0: shoes.base0,
        Valor_BaseImp: shoes.base12,
        Valor_IVA: shoes.iva,
        Valor_Total: shoes.total,
      );

      // TODO: FLUJO COMENTADO - Descomentar cuando se reactive
      // DWCheckOutRsp rsp = await DataWeb.getCheckOutId(req);
      // DWStatusRsp status = await DataWeb.ProcessPayment(rsp.checkoutId ?? "", tpayment);
      // Get.back();
      //
      // final mensajePopUp = '''
      // ID Transaccion: ${status.ResultId ?? 'N/A'}
      //
      // Codigo: ${status.ResultCode ?? 'N/A'}
      //
      // Descripcion: ${status.ResultDescription ?? 'N/A'}
      //
      // Detalle: ${status.DetailExtDesc ?? 'N/A'}
      //
      // Autorizacion: ${status.DetailAuth ?? 'N/A'}
      // ''';
      //
      // Get.dialog(
      //   AlertDialog(
      //     title: const Text('Resultado del Pago'),
      //     content: SingleChildScrollView(
      //       child: Text(mensajePopUp),
      //     ),
      //     actions: [
      //       TextButton(
      //         onPressed: () => Get.back(),
      //         child: const Text('Cerrar'),
      //       ),
      //     ],
      //   ),
      // );

      Get.back(); // Cerrar loading temporalmente

      _logger.w('Flujo de pago con checkout nuevo esta comentado');

      Get.dialog(
        AlertDialog(
          title: const Text('Advertencia'),
          content: const Text('Este flujo de pago esta deshabilitado temporalmente.'),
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
        ERROR CRITICO en openPaymentGateway():
         - Cliente: ${customer.first_name} ${customer.last_name}
         - Total: \$${shoes.total}
         - Error: $e
         - Stack: $st
        ''');
      }

      await ErrorManagementHelper.reportErrorToServer(
        error: e.toString(),
        action: 'procesar_pago_checkout_nuevo',
        process: 'ShoesDetailController.openPaymentGateway',
        token: Get.find<DashboardController>().modules.token,
        stackTrace: st.toString(),
      );

      if (Get.isDialogOpen ?? false) {
        Get.back(); // Cerrar loading
      }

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

  /// Procesa pago con tarjeta tokenizada
  ///
  /// [customer] Informacion del cliente
  /// [shoes] Producto a pagar
  /// [tpayment] Tipo de pago (corriente/diferido)
  Future<void> openPaymentGatewayToken(
    Customer customer,
    Shoes shoes,
    int tpayment,
  ) async {
    try {
      _logger.i('''
      Procesando pago con token:
       - Cliente: ${customer.first_name} ${customer.last_name}
       - Producto: ${shoes.name}
       - Total: \$${shoes.total}
       - Token: ${dwTokenCardRsp?.resultId}
      ''');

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

      // TODO: Obtener IP real del cliente
      const clientIp = '192.168.1.1';

      final req = DWTokenCheckOutReq(
        ClienteDocId: customer.ci,
        ClienteEmail: customer.email,
        ClienteIP: clientIp,
        ClientePApellido: customer.last_name,
        ClientePNombre: customer.first_name,
        Credito_Meses: 0,
        Credito_Tipo: tpayment,
        EnvioDireccion: customer.address,
        Valor_Base0: shoes.base0,
        Valor_BaseImp: shoes.base12,
        Valor_IVA: shoes.iva,
        Valor_Total: shoes.total,
        Token: dwTokenCardRsp?.resultId ?? '',
      );

      final status = await DataWeb.TokenProcessPayment(req);

      Get.back(); // Cerrar loading

      final mensajePopUp = '''
      ID Transaccion: ${status.ResultId ?? 'N/A'}
      
      Codigo: ${status.ResultCode ?? 'N/A'}
      
      Descripcion: ${status.ResultDescription ?? 'N/A'}
      
      Detalle: ${status.DetailExtDesc ?? 'N/A'}
      
      Autorizacion: ${status.DetailAuth ?? 'N/A'}
      ''';

      _logger.i('''
      RESULTADO PAGO CON TOKEN:
       - ResultId: ${status.ResultId}
       - ResultCode: ${status.ResultCode}
       - Description: ${status.ResultDescription}
      ''');

      // Mostrar resultado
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
        ERROR CRITICO en openPaymentGatewayToken():
         - Cliente: ${customer.first_name} ${customer.last_name}
         - Total: \$${shoes.total}
         - Error: $e
         - Stack: $st
        ''');
      }

      await ErrorManagementHelper.reportErrorToServer(
        error: e.toString(),
        action: 'procesar_pago_token_shoes',
        process: 'ShoesDetailController.openPaymentGatewayToken',
        token: Get.find<DashboardController>().modules.token,
        stackTrace: st.toString(),
      );

      if (Get.isDialogOpen ?? false) {
        Get.back(); // Cerrar loading
      }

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
    _logger.d('ShoesDetailController disposed');
    super.onClose();
  }
}

