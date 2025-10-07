import 'package:get/get.dart';

import '../controllers/info_customer_controller.dart';

/// Binding para el modulo de informacion del cliente
///
/// Inyecta las dependencias necesarias para gestionar
/// la informacion del cliente durante el proceso de pago,
/// incluyendo datos de facturacion y validaciones.
///
/// Dependencias:
/// - InfoCustomerController: Gestiona datos del cliente y facturacion
class InfoCustomerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<InfoCustomerController>(
      () => InfoCustomerController(),
    );
  }
}
