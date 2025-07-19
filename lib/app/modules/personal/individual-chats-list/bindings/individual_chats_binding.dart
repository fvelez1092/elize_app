import 'package:get/get.dart';
import 'package:elize/app/data/providers/personal/comunication/personal_comunication_provider.dart';

import '../controllers/individual_chats_controller.dart';

/// Binding para el módulo de chats individuales
///
/// Configura las dependencias necesarias para la funcionalidad
/// de chats individuales de comunicaciones del personal.
class IndividualChatsBinding extends Bindings {
  @override
  void dependencies() {
    // Asegurar que el provider esté disponible primero
    Get.lazyPut<PersonalComunicationProvider>(
      () => PersonalComunicationProvider(),
      fenix: true,
    );

    // Crear el controlador pasando el provider como dependencia
    Get.lazyPut<IndividualChatsController>(
      () => IndividualChatsController(Get.find<PersonalComunicationProvider>()),
    );
  }
}
