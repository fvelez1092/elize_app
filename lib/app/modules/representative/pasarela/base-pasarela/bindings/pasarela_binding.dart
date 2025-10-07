import 'package:get/get.dart';

import '../controllers/pasarela_controller.dart';

/// Binding para el modulo de pasarela de pagos
///
/// Inyecta las dependencias necesarias para el modulo principal
/// de la pasarela, incluyendo el controlador que maneja
/// la logica de tokenizacion y procesamiento de pagos.
///
/// Dependencias:
/// - PasarelaController: Controlador principal de la pasarela
class PasarelaBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PasarelaController>(
      () => PasarelaController(),
    );
  }
}
