import 'package:get/get.dart';

import '../controllers/tokenize_controller.dart';

/// Binding para el modulo de tarjetas tokenizadas
///
/// Inyecta las dependencias necesarias para gestionar
/// tarjetas guardadas, incluyendo listado, eliminacion
/// y procesamiento de pagos con tokens.
///
/// Dependencias:
/// - TokenizeController: Gestiona tarjetas tokenizadas y pagos con token
class TokenizeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TokenizeController>(
      () => TokenizeController(),
    );
  }
}
