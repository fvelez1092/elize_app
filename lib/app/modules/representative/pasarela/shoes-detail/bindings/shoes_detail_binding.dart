import 'package:get/get.dart';

import '../controllers/shoes_detail_controller.dart';

/// Binding para el modulo de detalles de producto
///
/// Inyecta las dependencias necesarias para mostrar
/// detalles de productos/servicios y procesar pagos
/// con tarjetas nuevas o tokenizadas.
///
/// Dependencias:
/// - ShoesDetailController: Gestiona detalles y procesamiento de pagos
class ShoesDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ShoesDetailController>(
      () => ShoesDetailController(),
    );
  }
}
