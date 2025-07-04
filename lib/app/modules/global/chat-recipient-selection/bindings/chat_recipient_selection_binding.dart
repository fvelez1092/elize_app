import 'package:get/get.dart';
import '../controllers/chat_recipient_selection_controller.dart';

/// Binding para la inyección de dependencias del módulo de selección de destinatarios.
///
/// Configura el controller necesario para la vista de selección de destinatarios
/// en el contexto de chats P2P.
class ChatRecipientSelectionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChatRecipientSelectionController>(
      () => ChatRecipientSelectionController(),
    );
  }
}
